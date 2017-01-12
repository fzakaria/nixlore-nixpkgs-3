From: "Nadrieril" <Nadrieril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When creating a bridge interface, the bridge doesn't appear
Date: Thu, 12 Jan 2017 18:30:06 +0000
Message-ID: <16230.c272242642@nixpkgs.nixlore.dev>
In-Reply-To: <16230@nixpkgs.nixlore.dev>
References: <16230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16230#issuecomment-272242642
X-GitHub-Login: Nadrieril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same problem on current unstable. Apparently nixos-rebuild detects that something has changed in the interfaces because it restarts dhcpcd.service, but it does not start br0-netdev.service...
