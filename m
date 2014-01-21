From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot boot 14.02 pre on AMD UEFI system
Date: Tue, 21 Jan 2014 11:19:13 +0000
Message-ID: <1559.c32845491@nixpkgs.nixlore.dev>
In-Reply-To: <1559@nixpkgs.nixlore.dev>
References: <1559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1559#issuecomment-32845491
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if you need to use a particular iso for UEFI support. Apart from that, are there any display issues when it freezes? Which GPU do you have? It might be worth blacklisting frame buffer modules e.g. modprobe.blacklist=nvidiafb
