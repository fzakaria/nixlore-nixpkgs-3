From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrazer: init at 2.3.1 (driver, daemon, lib and NixOS module)
Date: Fri, 28 Sep 2018 09:25:43 +0000
Message-ID: <47009.c425377696@nixpkgs.nixlore.dev>
In-Reply-To: <47009@nixpkgs.nixlore.dev>
References: <47009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47009#issuecomment-425377696
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roelvandijk what about using @lezed1's trick of having a `common.nix` file instead of `src.nix`? This saves a bit of common code. I implemented this at: 
https://github.com/LumiGuide/nixpkgs/compare/feat-openrazer...LumiGuide:feat-openrazer-common
