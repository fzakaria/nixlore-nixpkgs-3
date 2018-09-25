From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cb2bib: 1.9.8 -> 1.9.9
Date: Tue, 25 Sep 2018 15:36:47 +0000
Message-ID: <47338.c424393349@nixpkgs.nixlore.dev>
In-Reply-To: <47338@nixpkgs.nixlore.dev>
References: <47338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47338#issuecomment-424393349
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47338&attempt_id=246dc27a-91aa-4154-a5ed-ae9f2383215e)

Attempted: cb2bib

Partial log (click to expand)
```
/nix/store/zniv11k2hd8vibjgsjfsn5sak179czyz-cb2bib-1.9.9/bin/c2bimport: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/zniv11k2hd8vibjgsjfsn5sak179czyz-cb2bib-1.9.9/share/cb2bib/c2btools/isi2bib: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/zniv11k2hd8vibjgsjfsn5sak179czyz-cb2bib-1.9.9/share/cb2bib/c2btools/ris2bib: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/zniv11k2hd8vibjgsjfsn5sak179czyz-cb2bib-1.9.9/share/cb2bib/c2btools/bib2pdf: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/zniv11k2hd8vibjgsjfsn5sak179czyz-cb2bib-1.9.9/share/cb2bib/c2btools/med2bib: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/zniv11k2hd8vibjgsjfsn5sak179czyz-cb2bib-1.9.9...
postPatchMkspecs
postPatchMkspecs
postPatchMkspecs
/nix/store/zniv11k2hd8vibjgsjfsn5sak179czyz-cb2bib-1.9.9
```
