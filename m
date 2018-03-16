From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tkinter: fix darwin build
Date: Fri, 16 Mar 2018 20:29:36 +0000
Message-ID: <37141.c373835955@nixpkgs.nixlore.dev>
In-Reply-To: <37141@nixpkgs.nixlore.dev>
References: <37141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37141#issuecomment-373835955
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37141&attempt_id=df52b4cd-af18-47b1-833e-43f3fc99fd11)

Attempted: profanity

The following builds were skipped because they don't evaluate on x86_64-linux: stabber

Partial log (click to expand)
```
copying path '/nix/store/zl45w1h1lfywyz4b9ffnsc8988ydhprl-libgcrypt-1.8.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/pjw5r8xfxsf90qa6jl8zxcm837hvif7r-npth-1.5' from 'https://cache.nixos.org'...
copying path '/nix/store/37vyr6djvgbs52mqjn98s766570dcj2x-openldap-2.4.45' from 'https://cache.nixos.org'...
copying path '/nix/store/9b1d0xha9224x6qwpp9xpp7gn46wr54g-libotr-4.1.1' from 'https://cache.nixos.org'...
copying path '/nix/store/4sdim6njsvmfbmqxl24vlszawg9c51ac-pcsclite-1.8.23' from 'https://cache.nixos.org'...
copying path '/nix/store/cxsk92wxsyfna2pgrrxg6g7vwaxraz0x-pinentry-1.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/wif21wdw8ac243dkijmm2h5aazl3wdsc-gnupg-2.2.5' from 'https://cache.nixos.org'...
copying path '/nix/store/gb8wrlb0fjak7apqwldic0q9b3gzb3cd-gpgme-1.10.0' from 'https://cache.nixos.org'...
copying path '/nix/store/n8g03cag1pyhb5awkcy75znqhfx6gp2f-profanity-0.5.1' from 'https://cache.nixos.org'...
/nix/store/n8g03cag1pyhb5awkcy75znqhfx6gp2f-profanity-0.5.1
```
