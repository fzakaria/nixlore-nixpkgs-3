From: "rodrada" <rodrada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/blocky: fix network resolution
Date: Tue, 22 Dec 2026 16:35:48 +0000
Message-ID: <573252.c7959040927@nixpkgs.nixlore.dev>
In-Reply-To: <573252@nixpkgs.nixlore.dev>
References: <573252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573252#issuecomment-7959040927
X-GitHub-Login: rodrada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The fix should now be included in the latest release. Could you please try it @OriOnChip

Okay, nevermind. I tested it again and everything is running smoothly without `After=network-online.target`. It seems like my previous comment was just a misconfiguration on my part.

So, I can confirm it works fine now.
