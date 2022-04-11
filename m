From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kitty does not start more
Date: Mon, 11 Apr 2022 08:25:09 +0000
Message-ID: <80936.c1094700362@nixpkgs.nixlore.dev>
In-Reply-To: <80936@nixpkgs.nixlore.dev>
References: <80936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80936#issuecomment-1094700362
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know it's a tangential topic, but as for workarounds for such cases, I'd:
- look at https://hydra.nixos.org/job/nixpkgs/trunk/calibre.x86_64-linux
- `nix build /nix/store/70mp9j7lxbyy0ckg22y3g865y9mszlc0-calibre-5.37.0`
- and use that for now... or you can see git commit hashes there, too.
- I generally keep older profiles and fall back to those versions in case of encountering problems; not all issues get discovered during built time or even when using a package.
