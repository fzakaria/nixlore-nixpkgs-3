From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: add module
Date: Tue, 30 Aug 2016 16:34:00 +0000
Message-ID: <17933.c243499493@nixpkgs.nixlore.dev>
In-Reply-To: <17933@nixpkgs.nixlore.dev>
References: <17933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17933#issuecomment-243499493
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One advantage I see, when ExecStart is used over script, that in case of an error,
one can see exactly which command has failed with `systemctl status`.
