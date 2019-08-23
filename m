From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/xfce4-14: init
Date: Fri, 23 Aug 2019 19:50:19 +0000
Message-ID: <66859.c524440921@nixpkgs.nixlore.dev>
In-Reply-To: <66859@nixpkgs.nixlore.dev>
References: <66859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66859#issuecomment-524440921
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only last case I think we should be concerned about is the closure size vs the older version of xfce.
I'm guessing users of xfce would like things to be lightweight and I'd like to be sure it's still acceptable by that standard.
