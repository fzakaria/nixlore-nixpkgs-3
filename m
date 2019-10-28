From: "Shou" <Shou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etcher: init at 1.5.60
Date: Mon, 28 Oct 2019 23:45:38 +0000
Message-ID: <71404.c547193834@nixpkgs.nixlore.dev>
In-Reply-To: <71404@nixpkgs.nixlore.dev>
References: <71404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71404#issuecomment-547193834
X-GitHub-Login: Shou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've removed some unused libraries (`libnode.so` and `libffmpeg.so`) that `electron_3` already provides. They take a combined ~25MB so I think it's worth getting rid off.
