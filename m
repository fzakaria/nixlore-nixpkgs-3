From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow jdiskreport to build on Darwin
Date: Fri, 27 Nov 2020 07:51:03 +0000
Message-ID: <84219.c734696544@nixpkgs.nixlore.dev>
In-Reply-To: <84219@nixpkgs.nixlore.dev>
References: <84219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84219#issuecomment-734696544
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build

```
installing
Archive:  /nix/store/a9ff0f6dlr4rjl547hwf951gnaql3yk7-jdiskreport-1_4_1.zip
   creating: jdiskreport-1.4.1/
  inflating: jdiskreport-1.4.1/LICENSE.txt
  inflating: jdiskreport-1.4.1/README.txt
  inflating: jdiskreport-1.4.1/RELEASE-NOTES.txt
  inflating: jdiskreport-1.4.1/jdiskreport-1.4.1.jar
Running desktop-file validation
/nix/store/6bwrimwvcz0hr0vgxinw7wah8wm302hk-stdenv-darwin/setup: line 1336: desktop-file-validate: command not found
```
