From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: provide fallback for kernels with missing prlimit64
Date: Sun, 01 Mar 2020 21:55:49 +0000
Message-ID: <80961.c593150579@nixpkgs.nixlore.dev>
In-Reply-To: <80961@nixpkgs.nixlore.dev>
References: <80961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80961#issuecomment-593150579
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds reasonable.

I realize that I didn't explain my concern well enough (sorry for that!), but @edolstra summarized it pretty well: with those fixes people may expect maintenance for those platforms although we don't (and/or can't provide it properly). But I'm fine with adding a warning like you suggested :+1:
