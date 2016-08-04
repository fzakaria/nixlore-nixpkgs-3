From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: varnishlog does not work
Date: Thu, 04 Aug 2016 08:44:50 +0000
Message-ID: <7495.c237491191@nixpkgs.nixlore.dev>
In-Reply-To: <7495@nixpkgs.nixlore.dev>
References: <7495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7495#issuecomment-237491191
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the reason is that localstatedir is compiled with a wrong default ($out/var/varnish) into the tools. I'm preparing a fix right now.
