From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elasticsearch: add 5.x package, service
Date: Tue, 23 May 2017 12:20:47 +0000
Message-ID: <25857.c303380421@nixpkgs.nixlore.dev>
In-Reply-To: <25857@nixpkgs.nixlore.dev>
References: <25857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25857#issuecomment-303380421
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also getting the "Too many open files" error on `elasticsearch-2.4.4`. It would be great to get the LimitNOFILE fix from @fadenb on `release-17.03` as well.

Speaking of which: since this whole change is backwards compatible we could cherry-pick this on `release-17.03`. I would love to try out the latest elasticsearch on our production systems!
