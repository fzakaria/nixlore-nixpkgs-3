From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dvorak keyboard layout disappeared from NixOS/Xorg
Date: Fri, 05 May 2017 07:57:25 +0000
Message-ID: <25526.c299404780@nixpkgs.nixlore.dev>
In-Reply-To: <25526@nixpkgs.nixlore.dev>
References: <25526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25526#issuecomment-299404780
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry about that!

I'll have a look at getting the checker to work precisely like xkb does it. In the meantime, it could be reverted if it's acutely causing major issues, but given that at least for the dvorak case there's a workaround I don't think it's that bad? In any case, I'll have a look at fixing it this weekend.
