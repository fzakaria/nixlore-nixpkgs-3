From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Switch to another configuration crashes X server
Date: Sun, 13 Oct 2019 06:48:17 +0000
Message-ID: <70954.c541392102@nixpkgs.nixlore.dev>
In-Reply-To: <70954@nixpkgs.nixlore.dev>
References: <70954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70954#issuecomment-541392102
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, looks like there were two issue, if you're using boot splash (plymouth),  #71065 should probably fix things.
