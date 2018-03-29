From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opencv3: pkg-config has a bogus path
Date: Thu, 29 Mar 2018 11:35:11 +0000
Message-ID: <35886.c377207501@nixpkgs.nixlore.dev>
In-Reply-To: <35886@nixpkgs.nixlore.dev>
References: <35886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35886#issuecomment-377207501
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On second thought, wouldn't a command like that always succeed in a Nix build environment where glib is available, due to how Nix (or the standard builder) sets up include paths for the compiler?
