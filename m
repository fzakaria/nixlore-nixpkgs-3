From: "mlen" <mlen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: chrome remote desktop
Date: Wed, 23 Dec 2020 16:36:25 +0000
Message-ID: <34084.c750377613@nixpkgs.nixlore.dev>
In-Reply-To: <34084@nixpkgs.nixlore.dev>
References: <34084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34084#issuecomment-750377613
X-GitHub-Login: mlen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got it working, but it is very bespoke (involves running `sed` over a binary). I'll try to clean it up and post in a gist.

Another pain point is that the hash of the latest .deb changes from time to time and requires updates.
