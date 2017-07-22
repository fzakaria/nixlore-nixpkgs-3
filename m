From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mailutils fails to build on master
Date: Sat, 22 Jul 2017 17:35:23 +0000
Message-ID: <27475.c317198580@nixpkgs.nixlore.dev>
In-Reply-To: <27475@nixpkgs.nixlore.dev>
References: <27475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27475#issuecomment-317198580
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some further testing and the commit breaking seems to be 2bc7b4e134079cf72307538e57b8968cfb27d70c (@orivej). With 2bc7b4e134079cf72307538e57b8968cfb27d70c reverted I was able to build mailutils.
