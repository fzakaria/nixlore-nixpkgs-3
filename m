From: "lenzj" <lenzj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dhcpcd is started before mac addresses are set
Date: Wed, 29 Jan 2020 02:03:12 +0000
Message-ID: <74471.c579558814@nixpkgs.nixlore.dev>
In-Reply-To: <74471@nixpkgs.nixlore.dev>
References: <74471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74471#issuecomment-579558814
X-GitHub-Login: lenzj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm the issue as well.  My temporary solution was to configure the interface with a static address until the dhcpcd / mac address order issue is resolved.
