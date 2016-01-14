From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firewall blocks internal libvirtd packets
Date: Thu, 14 Jan 2016 08:44:12 +0000
Message-ID: <9067.c171573358@nixpkgs.nixlore.dev>
In-Reply-To: <9067@nixpkgs.nixlore.dev>
References: <9067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9067#issuecomment-171573358
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wouldn't it be possible to configure the firewall for exactly is needed, namely disabled reverse path checking on the virtual interfaces created by libvirt?

I also think that the current defaults brick the libvirt package which then results in mails like "nixnops does not work with libvirt".

Additionally i am not really sure what kind of attacks checkReversePath really protects against (or fails to protect if disabled).
