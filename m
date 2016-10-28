From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Fetch one of
Date: Fri, 28 Oct 2016 14:17:54 +0000
Message-ID: <19582.c256932350@nixpkgs.nixlore.dev>
In-Reply-To: <19582@nixpkgs.nixlore.dev>
References: <19582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19582#issuecomment-256932350
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I think the upgrade mechanism should work on a whole package or even distribution (eg: gnome) level. But I agree that it needs to be fleshed out.

What I'll do for now in this PR is just keep the switching bits to make it easy to use nix-prefetch-url.
