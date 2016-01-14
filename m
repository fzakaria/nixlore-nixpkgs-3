From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firewall blocks internal libvirtd packets
Date: Thu, 14 Jan 2016 08:27:14 +0000
Message-ID: <9067.c171570518@nixpkgs.nixlore.dev>
In-Reply-To: <9067@nixpkgs.nixlore.dev>
References: <9067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9067#issuecomment-171570518
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wkennington The end result is less secure firewall. Currently the unintuitive side effect is that libvirt basically doesn't work, because DHCP server it uses won't work. We could document what people need to do, but then, why not just do it?
