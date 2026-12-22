From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yffi: 0.27.4 -> 0.28.2
Date: Tue, 22 Dec 2026 07:14:02 +0000
Message-ID: <564156.c7940945039@nixpkgs.nixlore.dev>
In-Reply-To: <564156@nixpkgs.nixlore.dev>
References: <564156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564156#issuecomment-7940945039
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > removed `Subscription`
> 
> 0.28 removes this which is used by jami.

`jami` seems to be the only consumer of `yffi` AFAICS, so we may be fine not updating the latter for now. But it would be good to notify upstream about this.
