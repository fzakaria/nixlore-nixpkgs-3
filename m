From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: anki: "Segmentation fault: 11" on macOS
Date: Wed, 23 May 2018 21:17:20 +0000
Message-ID: <40956.c391499423@nixpkgs.nixlore.dev>
In-Reply-To: <40956@nixpkgs.nixlore.dev>
References: <40956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40956#issuecomment-391499423
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked into this a while back and ultimately could not find the issue. I think it has something to do with mixing CoreFoundation SDKs (10.11 vs 10.12).
