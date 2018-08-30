From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable iwd support in networkmanager build
Date: Thu, 30 Aug 2018 07:33:25 +0000
Message-ID: <45762.c417219482@nixpkgs.nixlore.dev>
In-Reply-To: <45762@nixpkgs.nixlore.dev>
References: <45762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45762#issuecomment-417219482
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would say for most wifi networks `iwd` should be faster then wpa_supplicant. I have not tested it in combination with network-manager. There might be a few enterprise wifis (WPA-EAP) that might not work yet, because it is not possible to match subdomains when verifying the radius server (domain-suffix-match) - This was the case for my university (eduroam).
Nevertheless iwd would be an optional feature in network manager.
cc @jtojnar
