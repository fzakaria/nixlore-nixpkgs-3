From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Clarissa: init at 1.0-80-g00c2581
Date: Thu, 29 Feb 2024 08:16:21 +0000
Message-ID: <69660.c1970626773@nixpkgs.nixlore.dev>
In-Reply-To: <69660@nixpkgs.nixlore.dev>
References: <69660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69660#issuecomment-1970626773
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

converted to draft until the test can be sorted out
main issues there are:
1. actually networking the two machines
2. extracting the MAC, IPv4 and/or IPv6 addresses from the second machine, to check if they're detected on the first
