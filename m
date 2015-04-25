From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Configure NTP server via DHCP
Date: Sat, 25 Apr 2015 02:39:53 +0000
Message-ID: <7542.c96122438@nixpkgs.nixlore.dev>
In-Reply-To: <7542@nixpkgs.nixlore.dev>
References: <7542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7542#issuecomment-96122438
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know how it works, but it seems in isolation like the right way forward is to un-hardcode the ntp config and make a separate (configurable) module for it.
