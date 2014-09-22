From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/samba: change options
Date: Mon, 22 Sep 2014 06:20:06 +0000
Message-ID: <3995.c56332612@nixpkgs.nixlore.dev>
In-Reply-To: <3995@nixpkgs.nixlore.dev>
References: <3995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3995#issuecomment-56332612
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nbp Sounds good.

Just FYI, my reason for choosing configText is that currently configFile options are sometimes used for paths (see sudo module), sometimes for text. With configText you know what to put in :-)
