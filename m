From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postfix: add extraInit option
Date: Sat, 29 Nov 2014 20:55:58 +0000
Message-ID: <5183.c64964935@nixpkgs.nixlore.dev>
In-Reply-To: <5183@nixpkgs.nixlore.dev>
References: <5183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5183#issuecomment-64964935
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could just use `systemd.service.postfix.preStart = ""`; It will append.
