From: "4e6" <4e6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell modules: Make 17.09 forwards compatible
Date: Mon, 05 Feb 2018 11:59:32 +0000
Message-ID: <34557.c363064565@nixpkgs.nixlore.dev>
In-Reply-To: <34557@nixpkgs.nixlore.dev>
References: <34557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34557#issuecomment-363064565
X-GitHub-Login: 4e6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added the comments. and addressed @peti remark

Ellipsis is added to create (some kind of) backward compatibility. With ellipsis, when argument list is extended in _master_, we can still support both _master_ and _release_ just by passing extra arguments.
