From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rofi: 1.4.2 -> 1.5.0
Date: Wed, 14 Feb 2018 18:53:25 +0000
Message-ID: <34519.c365707672@nixpkgs.nixlore.dev>
In-Reply-To: <34519@nixpkgs.nixlore.dev>
References: <34519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34519#issuecomment-365707672
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The @grahamcofborg builds are not part of the normal github checks. 

The Mac build most likely fails because some Mac specific library isn't being linked.. I doubt the previous versions did build there.
