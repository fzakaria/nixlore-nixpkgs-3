From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xl2tpd: add the xl2tpOptions
Date: Mon, 23 Oct 2017 13:47:26 +0000
Message-ID: <30677.c338664288@nixpkgs.nixlore.dev>
In-Reply-To: <30677@nixpkgs.nixlore.dev>
References: <30677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30677#issuecomment-338664288
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, now that I thought about it a little bit more, I don't get why we should separate client and server. I'll just enable more options, but people can choose by setting the options.

A good next point on the roadmap would be to start several instances of the service.
