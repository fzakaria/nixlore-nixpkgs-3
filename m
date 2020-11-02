From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.enableIPv6 is broken
Date: Mon, 02 Nov 2020 18:05:26 +0000
Message-ID: <87802.c720635181@nixpkgs.nixlore.dev>
In-Reply-To: <87802@nixpkgs.nixlore.dev>
References: <87802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87802#issuecomment-720635181
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, but what's the point of `networking.enableIPv6` if it only disables it for dhcpcd, and not NetworkManager?
