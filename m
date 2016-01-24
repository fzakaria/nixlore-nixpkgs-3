From: "zohl" <zohl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add ChromiumOS kernels
Date: Sun, 24 Jan 2016 08:04:00 +0000
Message-ID: <12309.c174265974@nixpkgs.nixlore.dev>
In-Reply-To: <12309@nixpkgs.nixlore.dev>
References: <12309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12309#issuecomment-174265974
X-GitHub-Login: zohl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I'm afraid I didn't understand your problem. There is no mention of any sound/soc-related configs under the provided link.
First of all which of two kernels are you trying to build (ChromeOS, Raphael's one)? In the latter case there are indeed errors in sound/soc area, which can be eliminated by "SND_SOC n" config line (see [1]).

[1] https://github.com/NixOS/nixpkgs/pull/12576/files
