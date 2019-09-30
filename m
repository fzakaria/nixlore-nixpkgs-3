From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] home-assistant: 0.96.0 -> 0.99.2
Date: Mon, 30 Sep 2019 13:34:13 +0000
Message-ID: <70021.c536563047@nixpkgs.nixlore.dev>
In-Reply-To: <70021@nixpkgs.nixlore.dev>
References: <70021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70021#issuecomment-536563047
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So this isn't great due to the *massive* rebuild and this needing backporting to 19.09. I'll rework this to override the versions of the dependencies that cause the rebuild but it will realistically not be for another couple of days.
