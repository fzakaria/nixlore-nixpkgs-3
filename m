From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Disable nscd caching
Date: Thu, 15 Nov 2018 10:15:33 +0000
Message-ID: <50316.c438989138@nixpkgs.nixlore.dev>
In-Reply-To: <50316@nixpkgs.nixlore.dev>
References: <50316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50316#issuecomment-438989138
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arianvp when resolved is enabled, we can disable nscd caching, I agree.
To my knowledge nscd should respect DNS TTLs.
