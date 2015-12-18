From: "nightkr" <nightkr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: 1.9.4 -> 1.9.7
Date: Fri, 18 Dec 2015 13:30:04 +0000
Message-ID: <11515.c165779104@nixpkgs.nixlore.dev>
In-Reply-To: <11515@nixpkgs.nixlore.dev>
References: <11515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11515#issuecomment-165779104
X-GitHub-Login: nightkr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. SPDY support in nginx was dropped when HTTP2 support was added, since
SPDY was essentially the HTTP2 draft.
On 18 Dec 2015 14:19, "Domen Kožar" notifications@github.com wrote:

> Hmm this commit disables spdy. @teozkr https://github.com/teozkr is v2
> module incompatible with spdy?
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/11515#issuecomment-165775272.
