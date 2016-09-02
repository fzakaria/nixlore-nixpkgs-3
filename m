From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tcpcryptd should be enabled by default for security.
Date: Fri, 02 Sep 2016 22:41:06 +0000
Message-ID: <18176.c244503642@nixpkgs.nixlore.dev>
In-Reply-To: <18176@nixpkgs.nixlore.dev>
References: <18176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18176#issuecomment-244503642
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think tcpcryptd is a fantastic idea in principle but I'm -1 on enable-by-default. IMHO daemons that rewrite network traffic to that extend should be opt-in (principle of least surprise). 

On top of that I'm not convinced that exposing another daemon written in c to the Internet is a great idea :)
