From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gst-launch-1.0 prints printf usage on run
Date: Tue, 25 Jun 2019 14:58:46 +0000
Message-ID: <63751.c505483834@nixpkgs.nixlore.dev>
In-Reply-To: <63751@nixpkgs.nixlore.dev>
References: <63751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63751#issuecomment-505483834
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I always thought that nix shell setup code on non-NixOS should set NIX_PROFILES=$HOME/.nix-profile, but never got around to submitting a PR.
