From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: add module
Date: Wed, 05 Oct 2016 14:20:03 +0000
Message-ID: <17933.c251688549@nixpkgs.nixlore.dev>
In-Reply-To: <17933@nixpkgs.nixlore.dev>
References: <17933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17933#issuecomment-251688549
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I tried the example, I noticed that empty ExecStart= entries were generated.
To fix this I just made the user defined commands list instead, which also saves some code:
https://github.com/Mic92/nixpkgs/commit/826baaa86551c7d06b321e4072acf65710ae8c34
