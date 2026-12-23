From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wealthfolio: add OIDC options
Date: Wed, 23 Dec 2026 19:27:19 +0000
Message-ID: <606571.c8005885640@nixpkgs.nixlore.dev>
In-Reply-To: <606571@nixpkgs.nixlore.dev>
References: <606571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606571#issuecomment-8005885640
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I tested with Dex. The allowlisted account signed in and got a 200 from the protected API. An unlisted account got a 401. I’d keep the assertion as-is so password-only setups still work.
