From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager: network-online --wants--> NetworkManager-wait-online
Date: Sun, 05 May 2019 17:51:50 +0000
Message-ID: <60954.c489448188@nixpkgs.nixlore.dev>
In-Reply-To: <60954@nixpkgs.nixlore.dev>
References: <60954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60954#issuecomment-489448188
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtzWill I've just tried this on my 19.03 system that didn't run NetworkManager and had this very same issue. Now it runs network manager with this wait online target added and it works like a charm. So I'm very much in favor of pulling this in, not sure about @NixOS/backports though.

Also, this same issue does exists with the regular `networking.dhcpcd.enable`, but yeah, that's another issue.
