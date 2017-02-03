From: "rardiol" <rardiol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: /tmp has wrong permissions on install
Date: Fri, 03 Feb 2017 21:02:51 +0000
Message-ID: <22413.c277361567@nixpkgs.nixlore.dev>
In-Reply-To: <22413@nixpkgs.nixlore.dev>
References: <22413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22413#issuecomment-277361567
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I expect nixos-install to chmod /tmp if it's already there.
