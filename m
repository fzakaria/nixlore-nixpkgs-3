From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riot-web: make package configurable
Date: Sat, 03 Mar 2018 22:47:58 +0000
Message-ID: <36265.c370186101@nixpkgs.nixlore.dev>
In-Reply-To: <36265@nixpkgs.nixlore.dev>
References: <36265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36265#issuecomment-370186101
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually I've just been reminded that I could just `locations."/config.json".alias = pkgs.writeText ...;`.

But well, the person who told me that having also told me they first started to write the same PR as me then found this trick somewhere, I guess that's the “natural” way we expected to do stuff. So I'm leaving this open, despite the fact another solution exists :)
