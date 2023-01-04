From: "pmarreck" <pmarreck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: List-generations empty.
Date: Wed, 04 Jan 2023 18:28:45 +0000
Message-ID: <31351.c1371276128@nixpkgs.nixlore.dev>
In-Reply-To: <31351@nixpkgs.nixlore.dev>
References: <31351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31351#issuecomment-1371276128
X-GitHub-Login: pmarreck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found this page on this issue: https://nixos.wiki/wiki/NixOS_Generations_Trimmer

The script helped; I did have to change `default` to `system` in line 21 of this version of that script https://gist.githubusercontent.com/Bondrake/27555c9d02c2882fd5e32f8ab3ed620b/raw/e1e5dd68761a7f7e6a253fcb64905466104b9df9/trim-generations.sh in order to make it work on nixos via simply running it with sudo (and still using nix channels; haven't changed my global config over to flakes yet)
