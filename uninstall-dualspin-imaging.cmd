@echo off
setlocal DisableDelayedExpansion
(goto) 2>nul & set "PROJECT_UNINSTALLER=%~f0" & "%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -Command "$t=[IO.File]::ReadAllText($env:PROJECT_UNINSTALLER); $i=$t.IndexOf('# POWERSHELL BODY'+[char]10); if($i -lt 0){$t=$t.Replace(([string][char]13+[char]10),[string][char]10);$i=$t.IndexOf('# POWERSHELL BODY'+[char]10)}; if($i -lt 0){exit 1}; & ([scriptblock]::Create($t.Substring($i)))"
# POWERSHELL BODY
$ErrorActionPreference = 'Stop'
$project = 'dualspin-imaging'
$expectedSelf = '2458e2110f678ae20204b7c62f0edb1907962df3ba4b2de824c31819760390c6'
$manifest = @'
[
 {
  "path": ".gitignore",
  "hashes": [
   "0ef792f1cd7d513277a95cfc72a3d7051543d8c0a8b55926e1c0d8fe2c5ceb01",
   "28ab67b623a537c0c6031b0bd9d9af40853df56d86539056dfa0543362507674"
  ]
 },
 {
  "path": "README.md",
  "hashes": [
   "1554343e7b9262ffe0253a47e8317d7fb91f7bfda7df714d1d3ba2f448b0df9c",
   "41a5b6d77a323181ad5a26902cda2962169795d33b33f40068ec21a9c6a287b2",
   "55af29a170719dc7eb95df8d6981c347c62ed04bab9dfc7e326d417d8b9e0089",
   "77293a95f067d18c7432a8884e56254e1e5021f3a4300486395089b3c03e395e"
  ]
 },
 {
  "path": "code/README.md",
  "hashes": [
   "732dcebd994a1823487725db8dc10301e27eedc94bd1257e0f0281e87f287586",
   "b2d5e709bcda984af4fd89899be3efaf56eb86143f265dde7bb4bd5368b7de14"
  ]
 },
 {
  "path": "code/animate_v004.py",
  "hashes": [
   "47418175f54245d1e87cccca306bbe37cb5e5242cbc0ce1779d518e6e1ef3cf5",
   "988ef09e958cb4ba6a5504adf626e14a12388e1e385be399117bd1d8721b2103"
  ]
 },
 {
  "path": "code/build_scene.py",
  "hashes": [
   "52a36b42a0bf9cb6c1c0aa2cee06dc44e36ffb1fdc34908397e4017414721dd7",
   "f59990f2b7ce5c2900bf41c3b09af3f5f4af06809041f51a0e0128e441aeb635"
  ]
 },
 {
  "path": "code/center_beams.py",
  "hashes": [
   "69a9da249984520daaf054aca1b8bc516a0e6d9aca9afcad46671f3c1f20f2bf",
   "b7d692cf108fe72a94447b296f24c182d17c0a6eca752fad80e1c3e11c4d219c"
  ]
 },
 {
  "path": "code/configure_gpu.py",
  "hashes": [
   "2d4acc4bfb55f79aecd98c68beae56d58c3116e7d98650190636f91139633d7b",
   "aa3eb581c117164f0b71a469055c8dbb3dea349ae1f1e13449b1f43d9619d823"
  ]
 },
 {
  "path": "code/dual_sr.py",
  "hashes": [
   "81f93583da80fc1aa0f91886649a389babf6f379fe18e9131e33317bf832658c",
   "c41bd0d11bb9862e6e59222656db64b42c6ec5f9f7f5c2432f5910f1517d2f51"
  ]
 },
 {
  "path": "code/dual_sr_README.md",
  "hashes": [
   "6680ecf792d2c39892587a68df375d087a1d5bc8f8f50757c9a1549fb78eeffe",
   "bb976608c81b79f27d8256ddae7fa52d9a87e80e6fd99a3607654c5748511b23"
  ]
 },
 {
  "path": "code/paper_figures.ps1",
  "hashes": [
   "ca28b95178f0860e1e60ee16f47ef41eaa69c6226b6ee4fc3f27dbd0764acd62",
   "cec266352de0f18e463c029dd3196a7485340663e7d8b8e8640e0c2afa3a0e81"
  ]
 },
 {
  "path": "code/paper_figures_revision.ps1",
  "hashes": [
   "614f7d498f5441cfd1c6b790073178176fce5de675c9113a89f01dee112c8d92",
   "d72d825ee2ca1b78bd3255da624a471e4d2d9c439ca66c054a0a8f521c7c0cfc"
  ]
 },
 {
  "path": "code/polar_sr_cuda.py",
  "hashes": [
   "5a74497f59803da53270b381942873173102c957f31eac540fb9004a1a753f09",
   "978be48169ba9ef1e4b2e074a20565515deb09590e5a1425ae39f2b1e3d08457"
  ]
 },
 {
  "path": "code/polar_sr_cuda_README.md",
  "hashes": [
   "92c90edde3de48a7c878e6f951293e2d4961059f4f49c6876d62a05dda1481e3",
   "e1402ba3a15d47229454cefb63d62087e9f55323460d03aa5d070ece75ce628c"
  ]
 },
 {
  "path": "code/refine_figure_layout.py",
  "hashes": [
   "141c663e2a0f2cde9b579c97089af986de574cc0b79b605c5ca15a6c435b351d",
   "db9291ee828647cef815ce94b204f83cd4373c3f45b40b215adfdccfc6d3ff32"
  ]
 },
 {
  "path": "code/refresh_research_figure.py",
  "hashes": [
   "225d14dea914bf35d7661f1580ccbd9613630e24a2409ed0d52106a9d625202e",
   "9e7c044bd49e520e37c8f5aec54522bde8a2553a81f71ee5c0c80520ad4db5c9"
  ]
 },
 {
  "path": "code/render_v004.py",
  "hashes": [
   "6c294194ed819593555d52bfcfdeb8ed187c828a1f443cf2e38db1de21022a5e",
   "e8201240bcfb26a1f0dc1d881786e6f5bca0d8ebf1c342570ee7948ee7356784"
  ]
 },
 {
  "path": "code/research_figure.py",
  "hashes": [
   "44e1ae8677830f583cf8774132456904cfca478b76d2763f4b84e013efe5a73e",
   "5a4bc9de6e36a8d89f8d3fd4e66799f206e646deca517bba63299c776516fbf7"
  ]
 },
 {
  "path": "code/research_ppt.ps1",
  "hashes": [
   "6656a2755ee27ef8cfa629574e37feaabeec63d832568386084cd3878062f7f5",
   "aa2968f2d0afefda0380433da34af7a626a770bca3003d67aaaca7ab206e93cf"
  ]
 },
 {
  "path": "code/style_v004.py",
  "hashes": [
   "346186c8025527385aa45c1ddbdfb1acb5dbff5e9cd7351ccae54845751d537a",
   "95784ec319cb620280c6d88092135319dcfe121ba98c25c286a609ab66652251"
  ]
 },
 {
  "path": "code/upgrade_quality.py",
  "hashes": [
   "46312286030051f8999d29491f6d1df826bb3b29901aafd02bd9bdf4f5518daf",
   "6ab833a5f474c9ab375052c73b6bcd42e9f273eea38342ecdbeb6d18684071f5"
  ]
 },
 {
  "path": "code/verify_v004.py",
  "hashes": [
   "ad00dd994d896a96222debd809b02969c494a0393f4f56e522b638d905dd88e6",
   "f885463867eb0e7a37414b1c8ff9f4325c221bddce03aefe2b09cda79a3aa6af"
  ]
 },
 {
  "path": "models/alignment_v003.json",
  "hashes": [
   "2f5221f3bc07bba945dda51cd0a3580420f649706d57a6d34af1bffc84435352",
   "97f0068b883c2d9b539b32e31d81bdfb3b0b4f221515c332463b5a294684eee2"
  ]
 },
 {
  "path": "models/code_24_demo.png",
  "hashes": [
   "42324983c4d786b3a3322e29259e51c47eda4f2a8536a4dbbe7dd26f740bb4c6"
  ]
 },
 {
  "path": "models/detail_v002.png",
  "hashes": [
   "328a57e33b30748def17d54dd0b72bfeb586ac111aba17ba885d186778c429d7"
  ]
 },
 {
  "path": "models/detail_v003.png",
  "hashes": [
   "5440c6f9c39f725988c3e6aef5e025d411a4a396acab7cff05b04133589f16a2"
  ]
 },
 {
  "path": "models/detail_v004.png",
  "hashes": [
   "0516ec43b30f59b4cb3034f423a360f5449f4bb35c6d86f7f70a8a49ece65232"
  ]
 },
 {
  "path": "models/figure/apparatus.png",
  "hashes": [
   "a6588b3907ea879dc951b5cd71ca40291b7b12e378b7d029446437de7bcde4ff"
  ]
 },
 {
  "path": "models/figure/labels.json",
  "hashes": [
   "980edfc28b757c0e6575bcebc6e0afe8d7fa9d3ca332acf14d7f8a4aeadd5e7e",
   "a05b80c4dc0de78a9811bf9a92eebc43c4c0406adae2eb16fbfa360d5eb59219"
  ]
 },
 {
  "path": "models/figure/ppt_preview.png",
  "hashes": [
   "44ae98b9f69402340fcf100e4e707ec5539521b8b6424dd7bae279566a5273b3"
  ]
 },
 {
  "path": "models/figure/research_base.png",
  "hashes": [
   "73f22faa520d75fa9ac03f5f31117f26364085404c1f6b98407939813fdeb773"
  ]
 },
 {
  "path": "models/figure/research_notes.md",
  "hashes": [
   "c5deac445bbe11a1200fe5a328ea054dc5125cc1122f91ce376eb5705cc5fa6f",
   "f0b20e6396afc0af0149bfc9fa84ef69e1001b7668f44156c7f940acbabec429"
  ]
 },
 {
  "path": "models/figure/research_v005.blend",
  "hashes": [
   "107ac8385306d02c396dbbe5b0e3374f7674dd91e513b33b838b759bf835a0fc"
  ]
 },
 {
  "path": "models/figure/research_v005.png",
  "hashes": [
   "233dc3a361ba6a4d4d1277268ae6e5a729022eaf62c8a57d83080b275a96efa0"
  ]
 },
 {
  "path": "models/figure/research_v005.pptx",
  "hashes": [
   "a7e16087dceefb082757cdd3fe40663e9a637ac1570641e4c54ebbb6d988d485"
  ]
 },
 {
  "path": "models/gpu_settings.json",
  "hashes": [
   "44c4356753706d63d130ab5c5f33bd6c3e81340675ccef61436b2e7742a79db1",
   "da92e5245a5c5e0aac920c3f2719835aa0223b4d6a04c2fc734829fe72568753"
  ]
 },
 {
  "path": "models/input_3_96.png",
  "hashes": [
   "bb8104d2f6bcdcdc867c0849182f9199d885da7565f4710ebdcfea0056dd4a1c"
  ]
 },
 {
  "path": "models/input_7_96.png",
  "hashes": [
   "514563f300cbea34a312db55bb784d30491f9a33e2c61cd755dac6a2a98ead3f"
  ]
 },
 {
  "path": "models/layout_v001.png",
  "hashes": [
   "b7acfec3b83730616c3c63717e69b4e4bc9dc65c529c52610b0b2235a6a06693"
  ]
 },
 {
  "path": "models/layout_v002_4k.png",
  "hashes": [
   "213cb5adea3f13b8ff650dc5f953f03da150efab606f3a6e61c59390964a2537"
  ]
 },
 {
  "path": "models/notes_v004.txt",
  "hashes": [
   "426b3670fc658e7887a4bde3c529d24449969d00875ba2be9550e449bae26fdc",
   "4d9a68623ad6e9ba290d74d5ec86eb3b87bffc5eafa9333952c0d1d8d518d613"
  ]
 },
 {
  "path": "models/optical_orbit_v004.blend",
  "hashes": [
   "97882a299808afe9a2435570ae250202804e2d263ea1d931b9a25ac8446d6174"
  ]
 },
 {
  "path": "models/optical_system_v001.blend",
  "hashes": [
   "acc5d651e325595d4dd5a73a338c65f291cf0b6136eae022400402b220bed326"
  ]
 },
 {
  "path": "models/optical_system_v002.blend",
  "hashes": [
   "26b583ea24711a9361b66effa346125581716ecebe290542ea13758886398a72"
  ]
 },
 {
  "path": "models/optical_system_v003.blend",
  "hashes": [
   "fe2a408e14e2451414d4d9703aaa53b10ca606a02a242e073a5239ee69fa3c95"
  ]
 },
 {
  "path": "models/optical_system_v004.blend",
  "hashes": [
   "f7d8006d8714592f72f6a86b32162c223aea96d738aad49b25fab08899b26c75"
  ]
 },
 {
  "path": "models/orbit_check_1.png",
  "hashes": [
   "442f9d6a6c1e19d6dc6c6428528bd8d25540e25c26f7693ef260fc95d1273a18"
  ]
 },
 {
  "path": "models/orbit_check_145.png",
  "hashes": [
   "53b8b0bb928fb1d8643509b1051fd270c312e9efe9c54a8eb537b363161dcbcc"
  ]
 },
 {
  "path": "models/orbit_check_49.png",
  "hashes": [
   "4149507743e426b6813506fc2d038692118bef1b20d2c0de9a2eca7b7ca5a8bf"
  ]
 },
 {
  "path": "models/orbit_check_97.png",
  "hashes": [
   "1ec52eecd11955066a0ee5d301ed89d1e79f5ca529df2ca345bab64dee303f5a"
  ]
 },
 {
  "path": "models/orbit_v004.mp4",
  "hashes": [
   "807d5187eaa4d1b5c8a8a3ed9e977791089f22d77a5b47566f8c45f034896393"
  ]
 },
 {
  "path": "models/overview_v001.png",
  "hashes": [
   "0c92df978cda607c238128e422b982db17a9ece54a36327cfd95367aa77d8786"
  ]
 },
 {
  "path": "models/overview_v002_4k.png",
  "hashes": [
   "9775f7816620628bc9d4f3f73fd017b8e2751378ad118753e998c26f43db2697"
  ]
 },
 {
  "path": "models/overview_v003_4k.png",
  "hashes": [
   "696e336f73de6fb1627af5e4f908ece297d27bb20f715b271a54a39193a61a43"
  ]
 },
 {
  "path": "models/overview_v004_4k.png",
  "hashes": [
   "6f5a625beb37a7ea9153b5ab47827446893e79488ea75acd26e32fc6f288608d"
  ]
 },
 {
  "path": "models/overview_v004_4k.png0009.png",
  "hashes": [
   "6f6e4b7e3a3e3e73c10ea792c496dec4124cdd03836c2f07b4c2ab66827ca17f"
  ]
 },
 {
  "path": "models/overview_v004_4k.png0011.png",
  "hashes": [
   "218740166a717297f79b72349a85143b22ba40a9aabe2ed79c3e22908aac39bb"
  ]
 },
 {
  "path": "models/overview_v004_4k.png0018.png",
  "hashes": [
   "72b59fb64bdffc761b41e727a11ec23ddf12706c0e5bc3a1823807c5117fb700"
  ]
 },
 {
  "path": "models/overview_v004_4k.png0027.png",
  "hashes": [
   "a09bd8c720c8a95a4fad718aed0bf28210570496f9cf03d1f01461053dd32f32"
  ]
 },
 {
  "path": "models/overview_v004_4k.png0036.png",
  "hashes": [
   "7f5534fab237f3838b8622854b868613597af7f8046c9151dab24acc712d3bc6"
  ]
 },
 {
  "path": "models/overview_v004_4k.png0045.png",
  "hashes": [
   "2c24721a6c816dc317a0443ade2b8bfa567d3a5eb76f5aaed128c734b8133b4f"
  ]
 },
 {
  "path": "models/overview_v004_4k.png0054.png",
  "hashes": [
   "dff27849f0427dd2d4f2118770be2ce64c85ddab2c36091adbdb3efe27cf6359"
  ]
 },
 {
  "path": "models/overview_v004_4k.png0061.png",
  "hashes": [
   "1e35f222435906a21c7192854ca0651fc134a7768de77e0f1489aad386c51778"
  ]
 },
 {
  "path": "models/overview_v004_4k.png0062.png",
  "hashes": [
   "158d0547772ba3d078ba2716e903bd3d6188a4dbad0f06688224e89ea89420b8"
  ]
 },
 {
  "path": "models/overview_v004_4k.png0063.png",
  "hashes": [
   "eb991edd6bbf75f29219cff604f7b74e3f1e32b026b548f04db70c08694e80ef"
  ]
 },
 {
  "path": "models/overview_v004_4k.png0072.png",
  "hashes": [
   "f997f1093a3a8c95b4581e2caec6e5768cd1a96e895c8eaf99d77602446dd8a2"
  ]
 },
 {
  "path": "models/quality_v002.json",
  "hashes": [
   "196c8f4e8f6386256689c3a9f2419b4adbbca2d2dad2d27d29e3086d21a2a96f",
   "3e80d653de91652ffde9e310a9adef2f030737eb57f586f107c6cc592f288305"
  ]
 },
 {
  "path": "models/style_v004.json",
  "hashes": [
   "2f443fcae9bb84390e89538a758f250a3bc5d7c4f7b59794598fea633dd9e108",
   "9c9e82c6e39a7dcb023cf1f23924fa3acbbd9ccb3040bfe9bd0c1d1bca533317"
  ]
 },
 {
  "path": "models/validation_v001.json",
  "hashes": [
   "7a8132d17510041bc6e462e9a6ade137cf0b612db3df8e69d80f1434927cbbd0",
   "dff3c4e17fd61e865f79bdd9c1ee6f81110f964a9c3f91bd8c8e1a06b2abad6b"
  ]
 },
 {
  "path": "models/validation_v004.json",
  "hashes": [
   "c70daa7e48f06e38a20c9a81a9b4c245cfc75d5a193cac5c2fc2fb24bc8ed255",
   "f035798d79544edea72d7d16a2aad6b4eb9a1ba4e1ee254b6a72ed7b4f0c0468"
  ]
 },
 {
  "path": "models/viewing_guide.txt",
  "hashes": [
   "29b858a0bd1364decb9ab4cc1aff5a437e85a62260c1e4edf740340edbdd48e5",
   "85da45f45ac73ac080dca796caf636347fcda9a0bcf24027d1247cf87c238304"
  ]
 },
 {
  "path": "output/paper_figures/Fig1.png",
  "hashes": [
   "6a628677e239b1800966175346365130d9ef96ecd000c068341b0ff524b3fd97"
  ]
 },
 {
  "path": "output/paper_figures/Fig2.png",
  "hashes": [
   "3dbc3943bf2f3f37b81dfb93267a2bf2199f8b6b41bb37f12cdba0a5379cec78"
  ]
 },
 {
  "path": "output/paper_figures/Fig3.png",
  "hashes": [
   "68e96f04733ce91a43d8cbece5d1e110fb093489633f1680f7c38c7f5d65e412"
  ]
 },
 {
  "path": "output/paper_figures/Fig4.png",
  "hashes": [
   "407cacad0a91d22f81d437caf3490d6d85570af21c4343655d121299e76b4589"
  ]
 },
 {
  "path": "output/paper_figures/Fig5.png",
  "hashes": [
   "1d56d5b6d2ac9a8b127f606ea71dc06bf90ecf641b9a8df26f2b85a1cb463278"
  ]
 },
 {
  "path": "output/paper_figures/dual_polarization_paper_figures.pptx",
  "hashes": [
   "ed4a6db8c283e2a6af2593ab01fcc7474e02c2dbe0d2de4ebc3b9711f4cd3d37"
  ]
 },
 {
  "path": "output/paper_figures/图注与文献.md",
  "hashes": [
   "abf103d56eded78beb5d02884bba66b4af290af700a6ba48a75c15cf26029e30",
   "f691f838efa909b6f32849107b0a5ca7569bc1d50653dc130ff4911e566296ad"
  ]
 },
 {
  "path": "output/paper_figures_direct/Fig1_dual_polarization.png",
  "hashes": [
   "9770bc0713a5178e3252650cafd1887c3589025fce501219698a8cdc5c8fcf04"
  ]
 },
 {
  "path": "output/paper_figures_direct/Fig1_dual_polarization_blender.png",
  "hashes": [
   "c0832eb1954cb5110bab365d7361c9bc5458cde236c2f3245f461ed77e37b288"
  ]
 },
 {
  "path": "output/paper_figures_v2/Fig1.png",
  "hashes": [
   "627a32029bf049629355253134291a59e71ce7f1ba8bd6651a5775e57023ff53"
  ]
 },
 {
  "path": "output/paper_figures_v2/Fig2.png",
  "hashes": [
   "98de2cf243a1386a3988b9e4b99d1724c57a9eff9772d7f0002885fa05c57a23"
  ]
 },
 {
  "path": "output/paper_figures_v2/Fig3.png",
  "hashes": [
   "13a88ae5260423ffbd589af0b0e679053bc8dfbc21704b6924ed4e38602a05b4"
  ]
 },
 {
  "path": "output/paper_figures_v2/Fig4.png",
  "hashes": [
   "ac5fddf8dbc0f1ad28c4c71d033602166176767b715e191ca10c1643ad819554"
  ]
 },
 {
  "path": "output/paper_figures_v2/Fig5.png",
  "hashes": [
   "70546de31da26509bda871b7c4349333ad172fd43d44795a06316bf0774c09da"
  ]
 },
 {
  "path": "output/paper_figures_v2/dual_polarization_paper_figures_v2.pptx",
  "hashes": [
   "0fcfb1d97413a1e218d80799bad4ee7d2897fa8205d729a1b432fcd7a69bb33d"
  ]
 },
 {
  "path": "output/paper_figures_v2/图注与数据来源.md",
  "hashes": [
   "9df36ca2b55595a300180e66162b78d544f2c0c9503e304f48eea335451f5ef9",
   "e5f38da30f837aef6a6548f398c03c924b076d4826ec9c3b39a60cb60fff2df8"
  ]
 },
 {
  "path": "paper_build/assets.py",
  "hashes": [
   "89a83dd03c6de8230b8b7b1f0e54c7d715f9f84d84831cde40db62be94ef3f4c",
   "b99b44c6bf454f85dee3d775dceaf5c15a582ede0f7e3c220908309823183e48"
  ]
 },
 {
  "path": "paper_build/assets/1_lr.png",
  "hashes": [
   "033b2527e371416dde7cd968032e8d2deca9f8d87aa794da88887e293e681a04"
  ]
 },
 {
  "path": "paper_build/assets/1_phase.png",
  "hashes": [
   "6552001b1e30664b181075e09cf3879efa9627c689dbb25b2ffa04a32f07a1fd"
  ]
 },
 {
  "path": "paper_build/assets/1_rec.png",
  "hashes": [
   "e7a7f5a179e1f6f675e64395aee5a7b461ef8325fae97adf185c05a646a1ae82"
  ]
 },
 {
  "path": "paper_build/assets/1_target.png",
  "hashes": [
   "04ab6b11ec0014a6baed86f9a13bb21a067f45283929a7df64d6921363532d5f"
  ]
 },
 {
  "path": "paper_build/assets/2_lr.png",
  "hashes": [
   "770163bc2d08e8bcdc5b51924dddcf15f55eb35e093667de244f0f16c8b3620a"
  ]
 },
 {
  "path": "paper_build/assets/2_phase.png",
  "hashes": [
   "29b0d7b72b0a171dac6badafc7419e03e193ab28d8c160471f757c72c1139a38"
  ]
 },
 {
  "path": "paper_build/assets/2_rec.png",
  "hashes": [
   "bc47fe5f93e0a90b96ceb2dd723274ea3af408b27011ab21260ef793d3745df8"
  ]
 },
 {
  "path": "paper_build/assets/2_target.png",
  "hashes": [
   "fa1de2f4be733661316afbffaedcb0d2800ea7288b15e1011e3971e74f970500"
  ]
 },
 {
  "path": "paper_build/assets/6_lr.png",
  "hashes": [
   "02a5cff31a91952c69e94dccbdbd651debfdff893ccf2d1e400810b71a2f5be0"
  ]
 },
 {
  "path": "paper_build/assets/6_phase.png",
  "hashes": [
   "ff2cdcc430ce4f4c712cd9a8d8eeb516d125d327905e71924fe08ef4fa19d232"
  ]
 },
 {
  "path": "paper_build/assets/6_rec.png",
  "hashes": [
   "a776c0a33b953f4450cab401c8feb4c45ab76aed2825f4d85f843aeb6c3249d8"
  ]
 },
 {
  "path": "paper_build/assets/6_target.png",
  "hashes": [
   "906e8bfc6c024af091fbcd2cf59e77f93b56dba10bc9c129f18c1884fbf65818"
  ]
 },
 {
  "path": "paper_build/assets/7_lr.png",
  "hashes": [
   "ae0cdad0c983b840367cfd8f9442af218e6ef306c70fc59cfbd9cab0186492f6"
  ]
 },
 {
  "path": "paper_build/assets/7_phase.png",
  "hashes": [
   "e27b562a2026c2ef8ff5681ac9e90baa0e709cf370b1331f4fd0e72b33ab89e8"
  ]
 },
 {
  "path": "paper_build/assets/7_rec.png",
  "hashes": [
   "c8c08023e3c78cfc0f3eb17ba2fc4c8b753c8ba7cfe98531beb27f60e96e12ce"
  ]
 },
 {
  "path": "paper_build/assets/7_target.png",
  "hashes": [
   "2dcdfe2151d749ce821b730acf907bf72451b6a8dbbd177886ccb7d71ad8473c"
  ]
 },
 {
  "path": "paper_build/assets/8_lr.png",
  "hashes": [
   "15e4b278214c1b85e1748de16954e6709755bd071cd71d16e377ecbf2ccd38e9"
  ]
 },
 {
  "path": "paper_build/assets/8_phase.png",
  "hashes": [
   "4082361334ca3a4c89434bd91b90f499fcd396eced9075153401260ad525481b"
  ]
 },
 {
  "path": "paper_build/assets/8_rec.png",
  "hashes": [
   "953a001eaba295368c39605f4d0bea7afb202aacf9ea1d1dd78b696497c2cd80"
  ]
 },
 {
  "path": "paper_build/assets/8_target.png",
  "hashes": [
   "f4de014f5a9ef945e065430200dcbaf4587e9e317664383bb3e15a8a1bd42db5"
  ]
 },
 {
  "path": "paper_build/assets/h_coarse.png",
  "hashes": [
   "3eacf90745b707d043c80f957fe9fdaca82aaee62cbcd05859b3b9b7b79995cf"
  ]
 },
 {
  "path": "paper_build/assets/h_fine.png",
  "hashes": [
   "419c0fa35b48c532d765c3e0f79399379d645aaeca30a4cf0c55de6a4cf4f2ee"
  ]
 },
 {
  "path": "paper_build/assets/profiles.json",
  "hashes": [
   "d4c7a979f9d7e1e9e0cda556ebf1dd2dc2736b7fd162608b575bf45c8178b8cb"
  ]
 },
 {
  "path": "paper_build/assets/v_coarse.png",
  "hashes": [
   "56edf0eaccfee425b9534e019a4aada0377f5a5d3bb3ea9aee96ab56f5aa0d53"
  ]
 },
 {
  "path": "paper_build/assets/v_fine.png",
  "hashes": [
   "892067178cab696f1569c2609e7ee4d8474a44faee1b6de1368503f7817906ac"
  ]
 },
 {
  "path": "paper_build/compose_fig1_render.ps1",
  "hashes": [
   "3efdba7376c5df2cc74e0e1f6f679c74ef81087c3d926bb6ddea41643c86f612",
   "fa78d35abf4d75ea28c3a7eb318d34488a08258ca7063b423f993f051e22d314"
  ]
 },
 {
  "path": "paper_build/dof-02.png",
  "hashes": [
   "0c880be8eaf42ac8e70a7a028986c7fb62f6ddc971b55a263159fb2de7c7695c"
  ]
 },
 {
  "path": "paper_build/dof-03.png",
  "hashes": [
   "dd1454b78e5a31ff14fa5be3484541bdb9ac82dd18d5c2d9371d7d6b6caa9f81"
  ]
 },
 {
  "path": "paper_build/dof-04.png",
  "hashes": [
   "2b8ef20a2123aefc52d725fea2e0852cba8f26c51d5400a783c27bcc2d1cdb7b"
  ]
 },
 {
  "path": "paper_build/dof-05.png",
  "hashes": [
   "e444a64be2aa549c5383e5d6dae74be727b11d20a7164b70f18f8351970653a7"
  ]
 },
 {
  "path": "paper_build/inventory.py",
  "hashes": [
   "ad25f4e0c1263bd3977d91c2ee5a120768dceeafd4276ed7dc994af0eeb14f5d",
   "d318a454e3169157d68a37fe484008eb9c711054f5bc5162aa94eb53f3a1e692"
  ]
 },
 {
  "path": "paper_build/mux-02.png",
  "hashes": [
   "f4d029049bc87d7d93b4323e7d6d12e1e218fd47bff633b979c0770bb25447f0"
  ]
 },
 {
  "path": "paper_build/psr-02.png",
  "hashes": [
   "2d94789f50c0fe49ffdec721e68e4f6ab44c460669095354e7a28493faaa95a0"
  ]
 },
 {
  "path": "paper_build/psr-03.png",
  "hashes": [
   "3f8a6ffcf76703cb39a5a1c98334389750b0d413b61a5bf5dee908a3a0428981"
  ]
 },
 {
  "path": "paper_build/psr-04.png",
  "hashes": [
   "88ff2a65f77e0f7fa59ee2441e90903a718d608e3a1a53130f967198b713f326"
  ]
 },
 {
  "path": "paper_build/psr-05.png",
  "hashes": [
   "7a73d31f0e2513aa5d38d1a890d564fa0f121b03bef194a4777063a0165b08c1"
  ]
 },
 {
  "path": "paper_build/psr-06.png",
  "hashes": [
   "b7d9a5dc948ea52849c151fc83396eeec3f2af3cb2c1633559e794abac30fcc3"
  ]
 },
 {
  "path": "paper_build/revision_assets.py",
  "hashes": [
   "a46521056596a62a4850db0e7135f9f9934f2eb5ee3edc7522dbf5168ac85259",
   "aa126e188269dd2f6f239bde89b5641923f2e9ee22fde1bc470f82628906995f"
  ]
 },
 {
  "path": "paper_build/revision_assets/apparatus_crop.png",
  "hashes": [
   "89ec3817b08dc30a5520c5972f5dac3db69ed87c82d70aa48c2706e9d4d506ce"
  ]
 },
 {
  "path": "paper_build/revision_assets/coarse_2.png",
  "hashes": [
   "fe6d57e5d59dfcec91b993ea443bf929d60befb0830c669ba3e440e86c30cbd6"
  ]
 },
 {
  "path": "paper_build/revision_assets/coarse_4.png",
  "hashes": [
   "218570715cb14e827e4cbd811ffeba86c72833c9f329178a7a91ea3e6c59d0e9"
  ]
 },
 {
  "path": "paper_build/revision_assets/coarse_8.png",
  "hashes": [
   "475d32b66e3922249d75e9165561afb641fb8778e43a3d6b76b043acb6ec8de3"
  ]
 },
 {
  "path": "paper_build/revision_assets/fu_fig1_style.png",
  "hashes": [
   "d229c4de7b44609f4f30170896eec6c19ffd10f5ead7306514452a169fe11024"
  ]
 },
 {
  "path": "paper_build/revision_assets/horizontal_2.png",
  "hashes": [
   "b12c6d82ffd7c533ad3f29a1c8cf88d92bd4ab5bed84d68fec137385b5835828"
  ]
 },
 {
  "path": "paper_build/revision_assets/horizontal_4.png",
  "hashes": [
   "ac9d67a79fa67fba2746344c838b4fe0cd5b57a37f04323395233a834aef9ece"
  ]
 },
 {
  "path": "paper_build/revision_assets/horizontal_8.png",
  "hashes": [
   "c1d248cb97a70e0ddad5e55fd531f7cc534d0968ad0b972e4be784eefba1a5f9"
  ]
 },
 {
  "path": "paper_build/revision_assets/profiles.json",
  "hashes": [
   "14327a2f5583cfe2707d2bc90761867667f86a82cddfa9f4300d039921f7f781"
  ]
 },
 {
  "path": "paper_build/revision_assets/snapshot_fig1a_style.png",
  "hashes": [
   "6d486b780872c52588996fd5435ad53478039c172f53575fd67ff7d4711e03d1"
  ]
 },
 {
  "path": "paper_build/revision_assets/vertical_2.png",
  "hashes": [
   "1cd0282859324f9f7c430608d1b410f1d54a2a77e3f7b5a01902d2467998b5e4"
  ]
 },
 {
  "path": "paper_build/revision_assets/vertical_4.png",
  "hashes": [
   "6a885a87a5c998e4e01419c292340dc9a95117ac084d6247bdd62c5ef57fbd60"
  ]
 },
 {
  "path": "paper_build/revision_assets/vertical_8.png",
  "hashes": [
   "a2af63db8b87e21a20db5ef5f9fe02f5b48acad788fd05fb1aa28cc0a6986093"
  ]
 },
 {
  "path": "test/check_mnist.py",
  "hashes": [
   "d16bf222e7aade3f3f4fe234d334fa8312d3ac29f6b0963c004a0bf26b96ac96",
   "edf2ebbaaeed70597150e179de4bb3c80b045c265a76875b95a4b07206d3bd5e"
  ]
 },
 {
  "path": "test/export_results.py",
  "hashes": [
   "40a35961e89ea2fa2b2ea1f827df37026a4acb48aef6fe0229aed454b39fb9f3",
   "6e480469649a6a536fea6a828137b01bfe4a15fdbc78f8b12ff7c1983c8db1f2"
  ]
 },
 {
  "path": "test/run_cuda.cmd",
  "hashes": [
   "4ef6fb056f173aee1a6927928192f1fe602b1ba2999eef321709e7cb2e2c204b",
   "f5cf3b8f2cc31790d89d0e2da91eeccdf65ce09c8fd0bbaebe6dc3e938e92905"
  ]
 },
 {
  "path": "test/train_dual_pol.py",
  "hashes": [
   "93f5354d77b2e4afc7f1d12e0ade2e9b61c515417289e814f799881c3f926247",
   "e22b94a148d74385a4b72edd5164a38824ba0311c299d34ccd5087ebc359534c"
  ]
 },
 {
  "path": "test/train_dual_pol_fdmae.py",
  "hashes": [
   "06c9d193baf2aafc5db988fcf0785e2fda99c48f3f39973b06ffa814e0f56075",
   "61dbbe24b2e63cfd1d4365c27e1867baa4c1d3f304363a1bd690da499deba1ac"
  ]
 },
 {
  "path": "test/train_dual_pol_fresh.py",
  "hashes": [
   "49cba9261ad83d39c2c5ed7efd9efd248ca427593dc0035aca9ba7f42e485692",
   "eb8dc04bcf3376ff1fc99eda4f6ee2fb4a480be08c1cd62c1100de550665b061"
  ]
 },
 {
  "path": "test/train_dual_pol_improved.py",
  "hashes": [
   "468d1c41c7b86fad0d85397118ba863a6e85f8fb3b2752d6a707dca86c60cbcb",
   "84da5fe7c8bd62b6332f9252f240c133335dd69929b52bb4e254b5cfa44232e7"
  ]
 },
 {
  "path": "test/train_dual_pol_lab.py",
  "hashes": [
   "175b9b71f316932f0cde477142adadbd1db08513fb03c8e70f0f98df3e10d6bb",
   "9398e266fe485babbc61e64e55dd7b9cb231040c1863ad70f5f6262f187b06eb"
  ]
 },
 {
  "path": "test/train_dual_pol_lab_fast.py",
  "hashes": [
   "1f825f8ba0bedd247f4e2a266e94962f42f7333b15cc364fdc12c7c2c9d6e0b2",
   "6d1a0b9d33f8d1ab1058de89a99b009e33406510668577996a3b9730006747e8"
  ]
 },
 {
  "path": "test/运行说明.txt",
  "hashes": [
   "99aa40d82396fbd1fef5b7bfc6e2a561b13e3f7274c8346e721811d1edafda01",
   "a2676be5e14292c684e72f2d38d1a0df581e89db21ffc135cc3401eded764018"
  ]
 },
 {
  "path": "偏振调制演化推导.pdf",
  "hashes": [
   "6fbe463904683daddd7c66d0a39f4c052ca7e2babaf3a1d11633b6b20d6583bc"
  ]
 },
 {
  "path": "双通道偏振调制.txt",
  "hashes": [
   "3d62cbcb264ad19bc8549b65adf0072779b7f555603d1fd71e97967d6d1b5f8a",
   "c2550c8b4815cc44ff6a10b1ce66613d950ff5d54993c09c86066e2b5accb64c"
  ]
 },
 {
  "path": "项目说明.txt",
  "hashes": [
   "37a3ee7539b029ca8c766a9f335f2ee957d7b94268184caec0825ebaa5dafa8a",
   "ae521d7c04ec4ba3614f2c0b9b6da3480e3bc69a5e5021317703202a2e7004b8"
  ]
 }
]
'@ | ConvertFrom-Json
# Keep the opened file locked through verification and deletion. Deletion by
# handle avoids deleting a replacement at the same pathname after verification.
Add-Type -TypeDefinition @'
using System;
using System.ComponentModel;
using System.IO;
using System.Runtime.InteropServices;
using System.Security.Cryptography;
using System.Text;
using Microsoft.Win32.SafeHandles;
public static class ProjectFile {
    [StructLayout(LayoutKind.Sequential)]
    struct Info {
        public uint Attributes;
        public System.Runtime.InteropServices.ComTypes.FILETIME Created, Accessed, Written;
        public uint Volume, SizeHigh, SizeLow, Links, IndexHigh, IndexLow;
    }
    [DllImport("kernel32", CharSet=CharSet.Unicode, SetLastError=true)]
    static extern SafeFileHandle CreateFile(string path, uint access, uint share,
        IntPtr security, uint creation, uint flags, IntPtr template);
    [DllImport("kernel32", SetLastError=true)]
    static extern bool GetFileInformationByHandle(SafeFileHandle h, out Info info);
    [DllImport("kernel32", CharSet=CharSet.Unicode, SetLastError=true)]
    static extern uint GetFinalPathNameByHandle(SafeFileHandle h, StringBuilder path, uint len, uint flags);
    [DllImport("kernel32", SetLastError=true)]
    static extern bool SetFileInformationByHandle(SafeFileHandle h, int kind, ref byte delete, uint size);
    [DllImport("kernel32", SetLastError=true)]
    static extern bool GetFileInformationByHandleEx(SafeFileHandle h, int kind, IntPtr buf, uint size);
    static bool HasOnlyDownloadStreams(SafeFileHandle h) {
        const int size = 65536;
        IntPtr buf = Marshal.AllocHGlobal(size);
        try {
            if (!GetFileInformationByHandleEx(h, 7, buf, size)) return false;
            for (int i = 0; i <= size - 24;) {
                int next = Marshal.ReadInt32(buf, i), bytes = Marshal.ReadInt32(buf, i+4);
                if (bytes < 0 || bytes > size-i-24 || bytes%2 != 0) return false;
                string name = Marshal.PtrToStringUni(IntPtr.Add(buf, i+24), bytes/2);
                if (name != "::$DATA" && name != ":Zone.Identifier:$DATA") return false;
                if (next == 0) return true;
                if (next < 24 || next > size-i) return false;
                i += next;
            }
            return false;
        } finally { Marshal.FreeHGlobal(buf); }
    }
    public static bool Match(string path, string[] hashes, bool remove, bool self) {
        // OPEN_REPARSE_POINT; refuse link objects, aliases, and multiply linked files.
        using (var h = CreateFile(path, 0x80000000u | (remove ? 0x10000u : 0u),
                   1, IntPtr.Zero, 3, 0x00200000, IntPtr.Zero)) {
            if (h.IsInvalid) throw new Win32Exception();
            Info info;
            if (!GetFileInformationByHandle(h, out info)) throw new Win32Exception();
            if ((info.Attributes & (0x400 | 0x10)) != 0 || info.Links != 1) return false;
            if (!HasOnlyDownloadStreams(h)) return false;
            var final = new StringBuilder(32768);
            uint n = GetFinalPathNameByHandle(h, final, (uint)final.Capacity, 0);
            if (n == 0 || n >= final.Capacity ||
                !String.Equals(final.ToString(), @"\\?\" + path, StringComparison.Ordinal)) return false;
            using (var stream = new FileStream(h, FileAccess.Read))
            using (var sha = SHA256.Create()) {
                byte[] digest;
                if (self) {
                    string script = new StreamReader(stream, Encoding.UTF8).ReadToEnd().Replace("\r\n","\n");
                    string marker = "$expectedSelf = '" + hashes[0] + "'";
                    if (!script.Contains(marker)) return false;
                    digest = sha.ComputeHash(Encoding.UTF8.GetBytes(script.Replace(marker,
                        "$expectedSelf = '" + new String('0',64) + "'")));
                } else digest = sha.ComputeHash(stream);
                string hash = BitConverter.ToString(digest).Replace("-","").ToLowerInvariant();
                if (Array.IndexOf(hashes, hash) < 0) return false;
                byte yes = 1;
                if (remove && !SetFileInformationByHandle(h, 4, ref yes, 1)) throw new Win32Exception();
                return true;
            }
        }
    }
}
'@
$scriptPath = [IO.Path]::GetFullPath($env:PROJECT_UNINSTALLER)
$root = [IO.Path]::GetDirectoryName($scriptPath)
function Test-Location([string]$path) {
    if (!$path.StartsWith($root + '\', [StringComparison]::Ordinal) -or $path -notmatch '^[A-Za-z]:\\') { return $false }
    for ($dir = [IO.DirectoryInfo]::new([IO.Path]::GetDirectoryName($path)); $dir; $dir = $dir.Parent) {
        if ($dir.Attributes -band [IO.FileAttributes]::ReparsePoint) { return $false }
    }
    return $true
}
function Test-Entry($entry, [bool]$remove) {
    $path = [IO.Path]::GetFullPath([IO.Path]::Combine($root, $entry.path))
    if (!(Test-Location $path)) { return $false }
    return [ProjectFile]::Match($path, [string[]]$entry.hashes, $remove, [bool]$entry.self)
}
if ([IO.Path]::GetFileName($scriptPath) -cne "uninstall-$project.cmd" -or !(Test-Location $scriptPath)) {
    throw '卸载程序名称或所在路径不符合要求。'
}
$full = [IO.Path]::GetFileName($root) -in @($project, "$project-main", "$project-master")
$entries = @($manifest | Where-Object { $full -or $_.single })
if (!$entries.Count) { throw "请在 $project 或 $project-main 项目文件夹中运行。" }
$entries = @($entries | Where-Object { $full -or $_.single } | ForEach-Object {
    if (!$full) { $_.path = $_.single }
    $_
})
$self = [pscustomobject]@{path=[IO.Path]::GetFileName($scriptPath); hashes=@($expectedSelf); self=$true}
if (!(Test-Entry $self $false)) { throw '卸载程序校验失败。' }
if ($full) {
    $verified = $false
    foreach ($key in @($entries | Where-Object { $_.path -in @('README.md', 'code/dual_sr.py') })) {
        try { if (Test-Entry $key $false) { $verified = $true; break } } catch {}
    }
    if (!$verified) { throw '无法确认项目目录的身份，已停止。' }
}
Write-Host "项目 $project   目录 $root"
$approved = @()
$retry = $false
foreach ($entry in $entries) {
    $file = Join-Path $root $entry.path
    if (![IO.File]::Exists($file)) { continue }
    try {
        if (Test-Entry $entry $false) { $approved += $entry; Write-Host "将删除  $file" }
        else { Write-Host "保留    $file（内容或路径不匹配）" }
    } catch { $retry = $true; Write-Host "无法核对，保留  $file" }
}
if (!$approved.Count) { Write-Host '没有匹配的项目文件。'; return }
Write-Host "完成后也将删除卸载程序 $scriptPath"
if ((Read-Host "输入 $project 确认删除，直接回车取消") -cne $project) { Write-Host '已取消。'; return }
$keyNames = @('README.md', 'code/dual_sr.py')
$sequence = @($approved | Where-Object { $_.path -notin $keyNames }) + @($approved | Where-Object { $_.path -in $keyNames })
foreach ($entry in $sequence) {
    if ($retry -and $full -and $entry.path -in $keyNames) { Write-Host "保留以便重试  $($entry.path)"; continue }
    try {
        if (Test-Entry $entry $true) { Write-Host "已删除  $($entry.path)" }
        else { Write-Host "文件已变化，保留  $($entry.path)"; $retry = $true }
    } catch { $retry = $true; Write-Host "无法删除，保留  $($entry.path)" }
}
if (!$retry) {
    try { if (!(Test-Entry $self $true)) { Write-Host '卸载程序已保留。' } }
    catch { Write-Host '项目文件已处理，卸载程序可手动删除。' }
} else { Write-Host '卸载程序已保留，可关闭占用文件的程序后重试。' }
