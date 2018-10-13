From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php: 7.1.22 -> 7.1.23, 7.2.10 -> 7.2.11
Date: Sat, 13 Oct 2018 06:57:37 +0000
Message-ID: <48228.c429517049@nixpkgs.nixlore.dev>
In-Reply-To: <48228@nixpkgs.nixlore.dev>
References: <48228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48228#issuecomment-429517049
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xeji I've given up on darwin for this time. But it's been reported to upstream that it's still broken. And they managed to catch the logs this time before it was gone from of-borg log hosting.

So I've removed the darwin WIP commits and the current ones only affect Linux.

@GrahamcOfBorg build php71 php72
