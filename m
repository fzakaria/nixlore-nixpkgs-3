From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quaternion: 0.0.9.2 -> 0.0.9.3
Date: Wed, 07 Nov 2018 15:19:28 +0000
Message-ID: <49318.c436658752@nixpkgs.nixlore.dev>
In-Reply-To: <49318@nixpkgs.nixlore.dev>
References: <49318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49318#issuecomment-436658752
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main difference I see is that the dependencies as of this PR are:
```
/nix/store/g2yk54hifqlsjiha3szr4q3ccmdzyrdv-glibc-2.27
/nix/store/3v5r7fkrbkw2qajadvjbf6p6qriz9p1i-gcc-7.3.0-lib
/nix/store/lfxkhh1nnxvkdjmznwb1irdvxivsakam-qtbase-5.11.1
/nix/store/1b4wlsgsvbp9v735sf6v7hlk3iyf3c23-qtdeclarative-5.11.1
/nix/store/hihhjc4lpibcpd95p8dbr31wlfbgmx76-qtbase-5.11.1-bin
/nix/store/xmwy7bml6fwri29vj98hzcc6395g8s2z-qtsvg-5.11.1-bin
/nix/store/xmqimr3wd07nk2cmbzx3xn7n2phkimwl-qtdeclarative-5.11.1-bin
/nix/store/f5qk5a2a6nydq4q6ig2d6awai3dg5mnk-qtquickcontrols-5.11.1
/nix/store/zcym9hymp277hqagv7siwzx92734vbdb-quaternion-0.0.9.3
```

But your stack trace above includes:
```
/nix/store/b9hcxdqrrf931d41553xzqwjbc77g6ns-qtdeclarative-5.11.1
```
