From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tkey-verification: 1.0.0 -> 1.1.0
Date: Sun, 27 Dec 2026 16:28:46 +0000
Message-ID: <605520.c8125023494@nixpkgs.nixlore.dev>
In-Reply-To: <605520@nixpkgs.nixlore.dev>
References: <605520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605520#issuecomment-8125023494
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227162846.Oy2YYmkgYjKa7bKzcWCKHyrSVMvr4PB8kS9CPlW3iPE@z>

Contains a [security fix](https://bugbounty.tillitis.se/security-bulletins/tillitis-security-bulletin-261208-1), see changelog upstream : https://github.com/tillitis/tkey-verification/releases/tag/v1.1.0

But it does break some functionality (backporting this update, is probably not recommended) :
> TKeys bought earlier than December 8th 2026 can not be verified using tkey-verification v1.1.0 and above.
