From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] network interfaces: Reduce the start rate limit interval from 10 to 3 seconds
Date: Sun, 06 Nov 2016 15:45:37 +0000
Message-ID: <20222.c258689309@nixpkgs.nixlore.dev>
In-Reply-To: <20222@nixpkgs.nixlore.dev>
References: <20222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20222#issuecomment-258689309
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, "StartLimitIntervalSec = 3;" should _also_ go into the "network-link-${i.name}" service in network-interfaces.nix, but the github web editor can't do that.
