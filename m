From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dvipng extremely slow
Date: Thu, 19 Mar 2020 10:37:04 +0000
Message-ID: <82923.c601107676@nixpkgs.nixlore.dev>
In-Reply-To: <82923@nixpkgs.nixlore.dev>
References: <82923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82923#issuecomment-601107676
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the cited `convert` invocation produces a lower-resolution image. The timestamps in the strace output seem to be too low for a 1-second process. Interesting…
