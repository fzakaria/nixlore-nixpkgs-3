From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raspberrypifw: fix cross 'builds'
Date: Sun, 05 Aug 2018 20:41:19 +0000
Message-ID: <44349.c410546487@nixpkgs.nixlore.dev>
In-Reply-To: <44349@nixpkgs.nixlore.dev>
References: <44349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44349#issuecomment-410546487
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I mean is you can use `dpkg -x` to unpack the thing in place of the `ar` + `tar` like here: https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/version-management/gitkraken/default.nix#L72
