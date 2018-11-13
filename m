From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scikitlearn: 0.19.2 -> 0.20.0
Date: Tue, 13 Nov 2018 00:14:25 +0000
Message-ID: <50266.c438079416@nixpkgs.nixlore.dev>
In-Reply-To: <50266@nixpkgs.nixlore.dev>
References: <50266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50266#issuecomment-438079416
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like some numerical edge cases again that only trigger bugs on aarch64. I would suggest to just disable testing on that platform.
