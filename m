From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] home-assistant: add multiple dependencies
Date: Sun, 04 Mar 2018 14:36:30 +0000
Message-ID: <36108.c370233943@nixpkgs.nixlore.dev>
In-Reply-To: <36108@nixpkgs.nixlore.dev>
References: <36108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36108#issuecomment-370233943
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Another case for ```doCheck = false```.

I disagree. We don't lose anything by trying to run non-existent tests. And if the next version happens to include tests, they will just start working. There is only a net gain without any downside.
