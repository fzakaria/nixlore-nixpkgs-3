From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildStackProject: Set __noChroot to make it fail without sandbox
Date: Thu, 14 Nov 2019 00:14:58 +0000
Message-ID: <73362.c553664510@nixpkgs.nixlore.dev>
In-Reply-To: <73362@nixpkgs.nixlore.dev>
References: <73362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73362#issuecomment-553664510
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil Thanks for this change.  I was actually thinking of doing this myself.

I think this is okay as-is, if you'd like to go ahead and merge it.

However, if possible, I think it would be nice to add a little more documentation.  For example, either linking to the nix manual where it talks about `__noChroot`, or alternatively just adding a small example of running `nix-build` with `sandbox` set to `relaxed`.

As a new user, at one point I came across `__noChroot` and had no idea what it meant or where I could find more information about it.
