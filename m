From: "kierdavis" <kierdavis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ckb: fix missing modprobe dependency
Date: Tue, 09 Jan 2018 22:44:28 +0000
Message-ID: <33287.c356438949@nixpkgs.nixlore.dev>
In-Reply-To: <33287@nixpkgs.nixlore.dev>
References: <33287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33287#issuecomment-356438949
X-GitHub-Login: kierdavis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good to me - with this change no `sh: modprobe: command not found` message is logged by `ckb-daemon` when it starts up.
