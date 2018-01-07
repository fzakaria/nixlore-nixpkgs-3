From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Low-impact cross fixes
Date: Sun, 07 Jan 2018 17:01:54 +0000
Message-ID: <33474.c355836526@nixpkgs.nixlore.dev>
In-Reply-To: <33474@nixpkgs.nixlore.dev>
References: <33474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33474#issuecomment-355836526
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Dropped gcc, llvm commits, per request.  Should they go into a separate PR?
* Dropping libgpg-error commit, I'm not sure what you'd like done.  Can you make a PR for this?
* Dropping libssh2 hack, glad it's not needed :).
* Rebased onto master since I'm force-pushing anyway
