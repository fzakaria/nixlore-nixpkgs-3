From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_fwupd:_0.9.6_=E2=86=92_1.0.1?=
Date: Tue, 07 Nov 2017 16:28:32 +0000
Message-ID: <30252.c342539006@nixpkgs.nixlore.dev>
In-Reply-To: <30252@nixpkgs.nixlore.dev>
References: <30252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30252#issuecomment-342539006
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, just fetch the branch and rebuild from the directory. 

```
cd nixpkgs
git remote add jtojnar git@github.com:jtojnar/nixpkgs.git
git fetch jtojnar
git checkout jtojnar/fwupd
sudo nixos-rebuild switch -I nixpkgs=.
```
