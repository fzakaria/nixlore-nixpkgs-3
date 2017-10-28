From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dpkg: 1.18.24 -> 1.19.0.4
Date: Sat, 28 Oct 2017 04:24:03 +0000
Message-ID: <30854.c340138239@nixpkgs.nixlore.dev>
In-Reply-To: <30854@nixpkgs.nixlore.dev>
References: <30854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30854#issuecomment-340138239
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NeQuissimus I think this was always a problem when accessing binaries through store-paths rather than through `nix-shell` or in `systemPackages` that sets up `$PATH`.
I'll see what we can do about patching the external process calls.
