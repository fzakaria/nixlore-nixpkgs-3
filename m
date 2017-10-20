From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to prevent a requireFile derivation from being garbage-collected?
Date: Fri, 20 Oct 2017 19:30:42 +0000
Message-ID: <30609.c338301739@nixpkgs.nixlore.dev>
In-Reply-To: <30609@nixpkgs.nixlore.dev>
References: <30609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30609#issuecomment-338301739
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But that would need to be managed manually. I was thinking more of "keep it around as long as the relevant package is installed", like a runtime dependency.
