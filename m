From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patchwork: Init at 3.10.1
Date: Sat, 08 Sep 2018 07:29:32 +0000
Message-ID: <46062.c419620206@nixpkgs.nixlore.dev>
In-Reply-To: <46062@nixpkgs.nixlore.dev>
References: <46062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46062#issuecomment-419620206
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you very much for your review.

I privileged the appimage way because I personally had some pretty annoying experience with a npm-based derivation randomly breaking because of some loose upper/lower dependencies bounds in the past.

@cryptix is planning to implement a source-based derivation in a near future. 

I don't think we need two duplicate patchwork derivations in the nixpkgs repo. I'm just gonna keep this one in a overlay for now and close this PR. Is this ok for you @samueldr ?
