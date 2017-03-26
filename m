From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: regression on 17.03: firefox 52 tabs keep on crashing
Date: Sun, 26 Mar 2017 13:12:24 +0000
Message-ID: <24295.c289282486@nixpkgs.nixlore.dev>
In-Reply-To: <24295@nixpkgs.nixlore.dev>
References: <24295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24295#issuecomment-289282486
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm this. I must force e10s on though, it's disabled by default and for a good reason (it makes several addons go nuts).
