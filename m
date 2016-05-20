From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing network-manager.service systemd unit
Date: Fri, 20 May 2016 21:48:49 +0000
Message-ID: <15552.c220726626@nixpkgs.nixlore.dev>
In-Reply-To: <15552@nixpkgs.nixlore.dev>
References: <15552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15552#issuecomment-220726626
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A "fun" thing when bisecting is that the system closure must be _very_ small to have a chance of building successfully. There is a lot of breakage on master :-(
