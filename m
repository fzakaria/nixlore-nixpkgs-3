From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensmtpd: start service after network-online.target, not just network.target
Date: Tue, 15 Dec 2026 20:40:54 +0000
Message-ID: <401533.r6359775464@nixpkgs.nixlore.dev>
In-Reply-To: <401533@nixpkgs.nixlore.dev>
References: <401533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401533#pullrequestreview-6359775464
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thank you & sorry for the wait!

I had all but forgotten that I had worked around this exact issue in my config a while ago. While the concept of being "online" is a bit messy when considered private interfaces and such, that target is already there and it's at least a pragmatic step forward :)

Reviewed-by: phaer <phaer@users.noreply.github.com>
