From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] networkmanager: 1.16.0 -> 1.18.0
Date: Tue, 23 Apr 2019 05:48:04 +0000
Message-ID: <60060.c485652565@nixpkgs.nixlore.dev>
In-Reply-To: <60060@nixpkgs.nixlore.dev>
References: <60060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60060#issuecomment-485652565
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes and no :). I did not set out to remove this, and I'm not sure I'm aware it was removed. Even so, it wasn't quite "accidental" in that AFAICT it was simply determined not useful when I generated the patch :). Perhaps different settings were used previously, but it applies so I'm inclined to think it's alright. The next line is still the same, however, so I think if you'd prefer we can touchup the patch to keep it.

@cstrahan pointed out that it was actually removed from the patch file itself as opposed to what gets patched by it. My bad not noticing that it can stay like this no problem.
