From: "boronine" <boronine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Change download URL for IDEA editor
Date: Sat, 07 Feb 2015 11:56:38 +0000
Message-ID: <6211.c73361343@nixpkgs.nixlore.dev>
In-Reply-To: <6211@nixpkgs.nixlore.dev>
References: <6211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6211#issuecomment-73361343
X-GitHub-Login: boronine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I'm guessing my problems came from my bad network (probably the only way to explain the mysteriously changing sha). I undid the sha changes, so now this PR just changes `download-ln` to `download`. Thanks for the help, and huge kudos on your work. Nix is blowing my mind.
