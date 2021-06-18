From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wordpress: nginx support
Date: Fri, 18 Jun 2021 10:18:35 +0000
Message-ID: <84446.c863930929@nixpkgs.nixlore.dev>
In-Reply-To: <84446@nixpkgs.nixlore.dev>
References: <84446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84446#issuecomment-863930929
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @mohe2015 do you mean importing the commit you mention in this PR ?

Yeah but first what you think about the change (also adding the virtualHost attribute for nginx). I would like to have it to be able to change the nginx service name later (in my other PR) which may be needed but I'm not sure. I think this just hides the implementation details which also may be beneficial and makes usage a little bit better IMO
