From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Get rid of most @rpath nonsense on Darwin
Date: Sat, 25 Nov 2017 10:17:06 +0000
Message-ID: <30150.c346931624@nixpkgs.nixlore.dev>
In-Reply-To: <30150@nixpkgs.nixlore.dev>
References: <30150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30150#issuecomment-346931624
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm going to pick this into release (via `staging-17.09`) to ease the porting of Go packages to `release-17.09`. (Otherwise some of them encounter the "cycle detected" error.)
