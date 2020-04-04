From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xfce: add update script
Date: Sat, 04 Apr 2020 23:38:43 +0000
Message-ID: <84292.c609104650@nixpkgs.nixlore.dev>
In-Reply-To: <84292@nixpkgs.nixlore.dev>
References: <84292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84292#issuecomment-609104650
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-shell maintainers/scripts/update.nix --argstr path xfce.thunar`
```
$ nix-shell maintainers/scripts/update.nix --argstr path xfce.thunar
these derivations will be built:
  /nix/store/imwgiyl7pvygbp8nb0ricn7f75dg8mqr-update-thunar.drv
  /nix/store/ml7y43xm9gfx9cr65hw9xhw676hy3cnz-packages.json.drv
building '/nix/store/imwgiyl7pvygbp8nb0ricn7f75dg8mqr-update-thunar.drv'...
building '/nix/store/ml7y43xm9gfx9cr65hw9xhw676hy3cnz-packages.json.drv'...

Going to be running update for following packages:
 - thunar-1.8.9

Press Enter key to continue...

Running update for:
 - thunar-1.8.9: UPDATING ...
 - thunar-1.8.9: ERROR

--- SHOWING ERROR LOG FOR thunar-1.8.9 ----------------------

+ PATH=/nix/store/nl59c4d03f5gg761nchn47n73adx23nk-common-updater-scripts/bin:/nix/store/hzvl3dvv8651iqlb5g6gq5hzjzmhjn7m-coreutils-8.31/bin:/nix/store/2431nnxxn115zwh5yzf3xmm9jgpwplmp-curl-7.68.0-bin/bin:/nix/store/pmwf1fz03c5say5fnqk4m748rjb8kdy7-gnugrep-3.4/bin:/nix/store/9k90a16frvqdcxzkhxcjsi2qczv3i4x4-gnused-4.8/bin:/nix/store/4hcal6zvvvsjzb7565fgxm2myari8f1h-git-2.25.1/bin
++ git ls-remote --tags --refs https://git.xfce.org/xfce/thunar
+ tags='f92bcd19db4ea1c142cea25117d8c4d01842289f	refs/tags/thunar-0.3.0beta1
4d164cadb4a7bb7e4e87e3f52835d05fdb262348	refs/tags/thunar-0.3.2beta2
f3222d5982b806bcf063959e93e08e39f4c399d6	refs/tags/thunar-0.4.0rc1
c3acf126d1bf639eb09fc8afbcad6a3301821b38	refs/tags/thunar-0.5.0rc2
1c349420e9c1ca10cbd1cd8767941d6bffa97957	refs/tags/thunar-0.8.0
3f2f81a43903165df911269da36d074443f62e32	refs/tags/thunar-0.9.0
8003c1782d8ed6c7d99f40ec5caa058afc236fc1	refs/tags/thunar-0.9.80
fee42954b2b7989048850256a6f461f9973e33e6	refs/tags/thunar-0.9.91
fd73c938652516df869081e5603dac39bff5ea69	refs/tags/thunar-0.9.92
8e6e364d33028c7966221dfbf4da5d6d6ed509bc	refs/tags/thunar-0.9.93
51150702471ac79634cb86bbce242915dbb183bb	refs/tags/thunar-0.9.99.1
86d86fdcdbbe77ea0e10f87704db05e7854ed84f	refs/tags/thunar-1.0.0
b3783d55e1203d1ab9a42b6ce1db9d9b72e829ea	refs/tags/thunar-1.0.1
5bde6c60aa76743d529cf614773dae6872d5431c	refs/tags/thunar-1.0.2
e799dbba5665a3dae14beb63fdbccdee0b18dee3	refs/tags/thunar-1.1.0
47c1b6a5444ed71cd2139cb315cb6b5f407da68a	refs/tags/thunar-1.1.1
f7bec229f0b39eb593951b9f9ed9dec3d8fb3fa2	refs/tags/thunar-1.1.2
ec7dc84ffd668bff2696619e3c0afd0341043e40	refs/tags/thunar-1.1.3
6647219824eac49616d1976c4ceefebad782793b	refs/tags/thunar-1.1.4
956c9319a43afeaad35babfe5b6c7960a038de95	refs/tags/thunar-1.1.5
d5a05736f818d83995ae18d6b34cd9ed204e6a26	refs/tags/thunar-1.1.6
e2ae6b100a72f6be246075c7394acbfce1cbcc7f	refs/tags/thunar-1.2.0
59234c49919e8f3c07e433e2d12636509d5d84c4	refs/tags/thunar-1.2.1
efca0f59b7567206376d424bb04f6ce2b6fcaec8	refs/tags/thunar-1.2.2
327fd354f0dbb26528ac3f17c7356e68cc0dccf9	refs/tags/thunar-1.2.3
2918cbc8346b7b3db0b0f8e979f3ef0710128641	refs/tags/thunar-1.3.0
becb6e7bf67d1054bc718592e91993259a1d0037	refs/tags/thunar-1.3.1
fbb5770e161a35c1cc8920bf2d4effc94c6c232c	refs/tags/thunar-1.3.2
13d84597544a9382256d25880c71f359dcb4d9a4	refs/tags/thunar-1.4.0
841cbb6f4c4f1553ad34459b9a8f10f7247a13f7	refs/tags/thunar-1.5.0
7499cef0960a04ca5e790753e9b84e2367ed2deb	refs/tags/thunar-1.5.1
dec252c887aa134421fa94980b2843a34e1dea1a	refs/tags/thunar-1.5.2
5d58d7fa8cc65cf785fb12bf3ee92f954800e116	refs/tags/thunar-1.5.3
9296dc1c0dc44600b72f90971439581e0b8d83c5	refs/tags/thunar-1.6.0
0cfc7a9a7aa323a35008dc47ef7b85ed97b299df	refs/tags/thunar-1.6.1
73f34b8768bd4a2dbe19669bb26aff1ab847c030	refs/tags/thunar-1.6.10
d62a4325b93ae2ade59259bdd30f720de369f4e9	refs/tags/thunar-1.6.11
3eba2c9be5cd9ee33e483d077a64eef7e4323207	refs/tags/thunar-1.6.12
6477d741d64f50cf1e9e2cccaf3d34bc07c0a8f0	refs/tags/thunar-1.6.13
b3e278a686af5c4c7c18a66253b9d8ade63097f3	refs/tags/thunar-1.6.14
d6ae6107ddfd41a726e3e7484348167cbca54427	refs/tags/thunar-1.6.15
32252216ee8a6d0f3e5223844c8deb965029b1ea	refs/tags/thunar-1.6.16
7800e6a6274c7b333b8970204e948d245d251efb	refs/tags/thunar-1.6.17
24957f787bbd302003c4a721aa89cab2fc24856f	refs/tags/thunar-1.6.18
e86f742a5c1a6d04f4f5c13f8797c682d55370e4	refs/tags/thunar-1.6.2
d9cdd7dc77e8d99d23730cdb8926cc23b6ee7c27	refs/tags/thunar-1.6.3
0d2bccb391d74aab43e8374df244a680ff1067c9	refs/tags/thunar-1.6.4
f696c6370f7985af8a77702673a199468bae905f	refs/tags/thunar-1.6.5
0d89fd1b7d1333df92b580244ff57b8ba44cf08c	refs/tags/thunar-1.6.6
ddb82ba87361e464e84311991918f55742425425	refs/tags/thunar-1.6.7
57ef3c23e9faac25f04e7f07bedd78d277ddaa8c	refs/tags/thunar-1.6.8
4cde4c93ce70c6de470101bee5de843311a7ffbd	refs/tags/thunar-1.6.9
4532e4103f1e8f1c74420228dc7d3a6fc5760d3c	refs/tags/thunar-1.7.0
72ae20346ea1ab12675e7b150b39390044bdfb83	refs/tags/thunar-1.7.1
33c13e57b6d611e0f8fce125db85d059f6d6123c	refs/tags/thunar-1.7.2
e62b04d03009e425b1b9340b39385c59fd9eec1d	refs/tags/thunar-1.8.0
9bb4a55820ea076542ec0d92c806f850124957e3	refs/tags/thunar-1.8.1
e2610b44bbe28904ad44be52709a7dc74ed0103a	refs/tags/thunar-1.8.10
8303766abe6f7a081209c50ed8c6359175b13f20	refs/tags/thunar-1.8.11
d55d1b04984973d65a830526f7e9ab84e812c09c	refs/tags/thunar-1.8.12
a4c16eb508dc825eb103e0bd9f59fcab2ce47941	refs/tags/thunar-1.8.13
9c0b2c3cd3fd71cd2d741bda26e26a2ec4486033	refs/tags/thunar-1.8.14
f1c8878931cce9b68b002d3773b24c233e652f5b	refs/tags/thunar-1.8.2
2ac1ada6d6c6d6c5f8288507b573d8b87b9461de	refs/tags/thunar-1.8.3
878f1d3e3f79fb81b1ff191235feedbcff2e4b0d	refs/tags/thunar-1.8.4
4442c7efbf7734f03d793ac0e5edc90a64a9ab1c	refs/tags/thunar-1.8.5
f44587edca51e06ccee51e833f56369df4e6f1e5	refs/tags/thunar-1.8.6
857e47f4097a0958b17a4da7143d3390225845ff	refs/tags/thunar-1.8.7
769afc2858157256e04d4561013d0efca35c5440	refs/tags/thunar-1.8.8
ac7149ff417a4ece1c4f5c73a5c0a31c915da1c0	refs/tags/thunar-1.8.9
d6c688c47f0b92559dc3a0085a1122715c96a006	refs/tags/xfce-4.14.0
1ec1f71ecbaa2453b1a6a504dc44d79810b2592d	refs/tags/xfce-4.14pre1
a55781af7921b607d5583f0221b6f5bcc40d338c	refs/tags/xfce-4.14pre2
4fda5df2c2e3c879c2d4bfa6af4f2cc1e9df910c	refs/tags/xfce-4.14pre3
6910fc4580fedc6289c647268aad86f13a0d8727	refs/tags/xfce-4.4.0
eac5a7c76813585dd484a9726ee1254a7744e7c1	refs/tags/xfce-4.4.1
ae633a8eac1565a51e7774e86973eef8710103cf	refs/tags/xfce-4.4.2
fcc0c603c1649c349ff50dbc4e78e1e30ddaf587	refs/tags/xfce-4.4.3
483af9d25c78b8843669028b7274376e03a0625e	refs/tags/xfce-4.4beta1
77f309ad1bd4c90cc834ca7998216ebee15125df	refs/tags/xfce-4.4beta2
0b81b5c81c68652de3653162c27a5a27ccb4a88e	refs/tags/xfce-4.4rc1
05b6d07cb7ed987cb72693093acaee811742f475	refs/tags/xfce-4.4rc2
f241efc6f43e46c40908ce987121bfb6404b0fef	refs/tags/xfce-4.6.0
2ce6b259589135903c10a3774c2664e21d0bb229	refs/tags/xfce-4.6alpha
0d1ce3978afb8862c4a00d90e791c4fea824afc4	refs/tags/xfce-4.6beta1
ace74f1f3daca33bb5c17db5a58caff4eea15e17	refs/tags/xfce-4.6beta2
d33048504b77abe52978823dce29dab52e0456b7	refs/tags/xfce-4.6beta3'
++ /nix/store/pmwf1fz03c5say5fnqk4m748rjb8kdy7-gnugrep-3.4/bin/grep refs/tags/thunar-
++ echo 'f92bcd19db4ea1c142cea25117d8c4d01842289f	refs/tags/thunar-0.3.0beta1
4d164cadb4a7bb7e4e87e3f52835d05fdb262348	refs/tags/thunar-0.3.2beta2
f3222d5982b806bcf063959e93e08e39f4c399d6	refs/tags/thunar-0.4.0rc1
c3acf126d1bf639eb09fc8afbcad6a3301821b38	refs/tags/thunar-0.5.0rc2
1c349420e9c1ca10cbd1cd8767941d6bffa97957	refs/tags/thunar-0.8.0
3f2f81a43903165df911269da36d074443f62e32	refs/tags/thunar-0.9.0
8003c1782d8ed6c7d99f40ec5caa058afc236fc1	refs/tags/thunar-0.9.80
fee42954b2b7989048850256a6f461f9973e33e6	refs/tags/thunar-0.9.91
fd73c938652516df869081e5603dac39bff5ea69	refs/tags/thunar-0.9.92
8e6e364d33028c7966221dfbf4da5d6d6ed509bc	refs/tags/thunar-0.9.93
51150702471ac79634cb86bbce242915dbb183bb	refs/tags/thunar-0.9.99.1
86d86fdcdbbe77ea0e10f87704db05e7854ed84f	refs/tags/thunar-1.0.0
b3783d55e1203d1ab9a42b6ce1db9d9b72e829ea	refs/tags/thunar-1.0.1
5bde6c60aa76743d529cf614773dae6872d5431c	refs/tags/thunar-1.0.2
e799dbba5665a3dae14beb63fdbccdee0b18dee3	refs/tags/thunar-1.1.0
47c1b6a5444ed71cd2139cb315cb6b5f407da68a	refs/tags/thunar-1.1.1
f7bec229f0b39eb593951b9f9ed9dec3d8fb3fa2	refs/tags/thunar-1.1.2
ec7dc84ffd668bff2696619e3c0afd0341043e40	refs/tags/thunar-1.1.3
6647219824eac49616d1976c4ceefebad782793b	refs/tags/thunar-1.1.4
956c9319a43afeaad35babfe5b6c7960a038de95	refs/tags/thunar-1.1.5
d5a05736f818d83995ae18d6b34cd9ed204e6a26	refs/tags/thunar-1.1.6
e2ae6b100a72f6be246075c7394acbfce1cbcc7f	refs/tags/thunar-1.2.0
59234c49919e8f3c07e433e2d12636509d5d84c4	refs/tags/thunar-1.2.1
efca0f59b7567206376d424bb04f6ce2b6fcaec8	refs/tags/thunar-1.2.2
327fd354f0dbb26528ac3f17c7356e68cc0dccf9	refs/tags/thunar-1.2.3
2918cbc8346b7b3db0b0f8e979f3ef0710128641	refs/tags/thunar-1.3.0
becb6e7bf67d1054bc718592e91993259a1d0037	refs/tags/thunar-1.3.1
fbb5770e161a35c1cc8920bf2d4effc94c6c232c	refs/tags/thunar-1.3.2
13d84597544a9382256d25880c71f359dcb4d9a4	refs/tags/thunar-1.4.0
841cbb6f4c4f1553ad34459b9a8f10f7247a13f7	refs/tags/thunar-1.5.0
7499cef0960a04ca5e790753e9b84e2367ed2deb	refs/tags/thunar-1.5.1
dec252c887aa134421fa94980b2843a34e1dea1a	refs/tags/thunar-1.5.2
5d58d7fa8cc65cf785fb12bf3ee92f954800e116	refs/tags/thunar-1.5.3
9296dc1c0dc44600b72f90971439581e0b8d83c5	refs/tags/thunar-1.6.0
0cfc7a9a7aa323a35008dc47ef7b85ed97b299df	refs/tags/thunar-1.6.1
73f34b8768bd4a2dbe19669bb26aff1ab847c030	refs/tags/thunar-1.6.10
d62a4325b93ae2ade59259bdd30f720de369f4e9	refs/tags/thunar-1.6.11
3eba2c9be5cd9ee33e483d077a64eef7e4323207	refs/tags/thunar-1.6.12
6477d741d64f50cf1e9e2cccaf3d34bc07c0a8f0	refs/tags/thunar-1.6.13
b3e278a686af5c4c7c18a66253b9d8ade63097f3	refs/tags/thunar-1.6.14
d6ae6107ddfd41a726e3e7484348167cbca54427	refs/tags/thunar-1.6.15
32252216ee8a6d0f3e5223844c8deb965029b1ea	refs/tags/thunar-1.6.16
7800e6a6274c7b333b8970204e948d245d251efb	refs/tags/thunar-1.6.17
24957f787bbd302003c4a721aa89cab2fc24856f	refs/tags/thunar-1.6.18
e86f742a5c1a6d04f4f5c13f8797c682d55370e4	refs/tags/thunar-1.6.2
d9cdd7dc77e8d99d23730cdb8926cc23b6ee7c27	refs/tags/thunar-1.6.3
0d2bccb391d74aab43e8374df244a680ff1067c9	refs/tags/thunar-1.6.4
f696c6370f7985af8a77702673a199468bae905f	refs/tags/thunar-1.6.5
0d89fd1b7d1333df92b580244ff57b8ba44cf08c	refs/tags/thunar-1.6.6
ddb82ba87361e464e84311991918f55742425425	refs/tags/thunar-1.6.7
57ef3c23e9faac25f04e7f07bedd78d277ddaa8c	refs/tags/thunar-1.6.8
4cde4c93ce70c6de470101bee5de843311a7ffbd	refs/tags/thunar-1.6.9
4532e4103f1e8f1c74420228dc7d3a6fc5760d3c	refs/tags/thunar-1.7.0
72ae20346ea1ab12675e7b150b39390044bdfb83	refs/tags/thunar-1.7.1
33c13e57b6d611e0f8fce125db85d059f6d6123c	refs/tags/thunar-1.7.2
e62b04d03009e425b1b9340b39385c59fd9eec1d	refs/tags/thunar-1.8.0
9bb4a55820ea076542ec0d92c806f850124957e3	refs/tags/thunar-1.8.1
e2610b44bbe28904ad44be52709a7dc74ed0103a	refs/tags/thunar-1.8.10
8303766abe6f7a081209c50ed8c6359175b13f20	refs/tags/thunar-1.8.11
d55d1b04984973d65a830526f7e9ab84e812c09c	refs/tags/thunar-1.8.12
a4c16eb508dc825eb103e0bd9f59fcab2ce47941	refs/tags/thunar-1.8.13
9c0b2c3cd3fd71cd2d741bda26e26a2ec4486033	refs/tags/thunar-1.8.14
f1c8878931cce9b68b002d3773b24c233e652f5b	refs/tags/thunar-1.8.2
2ac1ada6d6c6d6c5f8288507b573d8b87b9461de	refs/tags/thunar-1.8.3
878f1d3e3f79fb81b1ff191235feedbcff2e4b0d	refs/tags/thunar-1.8.4
4442c7efbf7734f03d793ac0e5edc90a64a9ab1c	refs/tags/thunar-1.8.5
f44587edca51e06ccee51e833f56369df4e6f1e5	refs/tags/thunar-1.8.6
857e47f4097a0958b17a4da7143d3390225845ff	refs/tags/thunar-1.8.7
769afc2858157256e04d4561013d0efca35c5440	refs/tags/thunar-1.8.8
ac7149ff417a4ece1c4f5c73a5c0a31c915da1c0	refs/tags/thunar-1.8.9
d6c688c47f0b92559dc3a0085a1122715c96a006	refs/tags/xfce-4.14.0
1ec1f71ecbaa2453b1a6a504dc44d79810b2592d	refs/tags/xfce-4.14pre1
a55781af7921b607d5583f0221b6f5bcc40d338c	refs/tags/xfce-4.14pre2
4fda5df2c2e3c879c2d4bfa6af4f2cc1e9df910c	refs/tags/xfce-4.14pre3
6910fc4580fedc6289c647268aad86f13a0d8727	refs/tags/xfce-4.4.0
eac5a7c76813585dd484a9726ee1254a7744e7c1	refs/tags/xfce-4.4.1
ae633a8eac1565a51e7774e86973eef8710103cf	refs/tags/xfce-4.4.2
fcc0c603c1649c349ff50dbc4e78e1e30ddaf587	refs/tags/xfce-4.4.3
483af9d25c78b8843669028b7274376e03a0625e	refs/tags/xfce-4.4beta1
77f309ad1bd4c90cc834ca7998216ebee15125df	refs/tags/xfce-4.4beta2
0b81b5c81c68652de3653162c27a5a27ccb4a88e	refs/tags/xfce-4.4rc1
05b6d07cb7ed987cb72693093acaee811742f475	refs/tags/xfce-4.4rc2
f241efc6f43e46c40908ce987121bfb6404b0fef	refs/tags/xfce-4.6.0
2ce6b259589135903c10a3774c2664e21d0bb229	refs/tags/xfce-4.6alpha
0d1ce3978afb8862c4a00d90e791c4fea824afc4	refs/tags/xfce-4.6beta1
ace74f1f3daca33bb5c17db5a58caff4eea15e17	refs/tags/xfce-4.6beta2
d33048504b77abe52978823dce29dab52e0456b7	refs/tags/xfce-4.6beta3'
++ cut --delimiter=- --field=2
+ tags='0.3.0beta1
0.3.2beta2
0.4.0rc1
0.5.0rc2
0.8.0
0.9.0
0.9.80
0.9.91
0.9.92
0.9.93
0.9.99.1
1.0.0
1.0.1
1.0.2
1.1.0
1.1.1
1.1.2
1.1.3
1.1.4
1.1.5
1.1.6
1.2.0
1.2.1
1.2.2
1.2.3
1.3.0
1.3.1
1.3.2
1.4.0
1.5.0
1.5.1
1.5.2
1.5.3
1.6.0
1.6.1
1.6.10
1.6.11
1.6.12
1.6.13
1.6.14
1.6.15
1.6.16
1.6.17
1.6.18
1.6.2
1.6.3
1.6.4
1.6.5
1.6.6
1.6.7
1.6.8
1.6.9
1.7.0
1.7.1
1.7.2
1.8.0
1.8.1
1.8.10
1.8.11
1.8.12
1.8.13
1.8.14
1.8.2
1.8.3
1.8.4
1.8.5
1.8.6
1.8.7
1.8.8
1.8.9'
+ echo '# thunar-1.8.9'
+ echo '#   available tags:'
+ echo '0.3.0beta1
0.3.2beta2
0.4.0rc1
0.5.0rc2
0.8.0
0.9.0
0.9.80
0.9.91
0.9.92
0.9.93
0.9.99.1
1.0.0
1.0.1
1.0.2
1.1.0
1.1.1
1.1.2
1.1.3
1.1.4
1.1.5
1.1.6
1.2.0
1.2.1
1.2.2
1.2.3
1.3.0
1.3.1
1.3.2
1.4.0
1.5.0
1.5.1
1.5.2
1.5.3
1.6.0
1.6.1
1.6.10
1.6.11
1.6.12
1.6.13
1.6.14
1.6.15
1.6.16
1.6.17
1.6.18
1.6.2
1.6.3
1.6.4
1.6.5
1.6.6
1.6.7
1.6.8
1.6.9
1.7.0
1.7.1
1.7.2
1.8.0
1.8.1
1.8.10
1.8.11
1.8.12
1.8.13
1.8.14
1.8.2
1.8.3
1.8.4
1.8.5
1.8.6
1.8.7
1.8.8
1.8.9'
+ /nix/store/9k90a16frvqdcxzkhxcjsi2qczv3i4x4-gnused-4.8/bin/sed -e 's/^/#      /'
++ echo '0.3.0beta1
0.3.2beta2
0.4.0rc1
0.5.0rc2
0.8.0
0.9.0
0.9.80
0.9.91
0.9.92
0.9.93
0.9.99.1
1.0.0
1.0.1
1.0.2
1.1.0
1.1.1
1.1.2
1.1.3
1.1.4
1.1.5
1.1.6
1.2.0
1.2.1
1.2.2
1.2.3
1.3.0
1.3.1
1.3.2
1.4.0
1.5.0
1.5.1
1.5.2
1.5.3
1.6.0
1.6.1
1.6.10
1.6.11
1.6.12
1.6.13
1.6.14
1.6.15
1.6.16
1.6.17
1.6.18
1.6.2
1.6.3
1.6.4
1.6.5
1.6.6
1.6.7
1.6.8
1.6.9
1.7.0
1.7.1
1.7.2
1.8.0
1.8.1
1.8.10
1.8.11
1.8.12
1.8.13
1.8.14
1.8.2
1.8.3
1.8.4
1.8.5
1.8.6
1.8.7
1.8.8
1.8.9'
++ sort --version-sort
++ tail -1
+ latest_tag=1.8.14
+ '[' 1.8.9 '!=' 1.8.14 ']'
++ EDITOR=echo
++ /nix/store/83f38s2vp9nlkh3akilbhw2869xy0b9l-nix-2.3.3/bin/nix edit -f. xfce.thunar
+ pfile=/alt/nixpkgs/lib/attrsets.nix
+ echo '   git add /alt/nixpkgs/lib/attrsets.nix '
+ echo '   git commit -m "xfce.thunar: 1.8.9 -> 1.8.14"'
+ update-source-version xfce.thunar 1.8.14
update-source-versions: error: Couldn't locate old source hash '01w60csbs2nq1bhb8n1bnmjmx48fm0va3qbnq84z0h2dxpr80b1w' (or it appeared more than once) in '/alt/nixpkgs/lib/attrsets.nix'!


--- SHOWING ERROR LOG FOR thunar-1.8.9 ----------------------
```
