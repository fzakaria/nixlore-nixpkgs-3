From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Backport "Fix #18316 - Revert #14398, Using self prevent aliasing overriden packages"
Date: Mon, 31 Oct 2016 18:44:21 +0000
Message-ID: <18897.c257383165@nixpkgs.nixlore.dev>
In-Reply-To: <18897@nixpkgs.nixlore.dev>
References: <18897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18897#issuecomment-257383165
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor `self.` is used for other reasons, so a grep would not highlight all the one that should be removed unfortunately.  I removed all the one I previously introduced.
