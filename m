From: "binarin" <binarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rabbitmq: make all dependencies explicit
Date: Sun, 19 Jan 2020 11:46:31 +0000
Message-ID: <47728.c575996506@nixpkgs.nixlore.dev>
In-Reply-To: <47728@nixpkgs.nixlore.dev>
References: <47728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47728#issuecomment-575996506
X-GitHub-Login: binarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch  I've replaced the locale with `C.UTF-8`, and re-based to the latest `master`. I've also run the test, and there were neither warnings nor problems with systemd activation check.
