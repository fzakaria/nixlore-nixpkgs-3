From: "hectorj" <hectorj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dnsmasq service fails to start (is not allowed to own the service "uk.org.thekelleys.dnsmasq")
Date: Sat, 05 Aug 2017 09:26:43 +0000
Message-ID: <27504.c320433086@nixpkgs.nixlore.dev>
In-Reply-To: <27504@nixpkgs.nixlore.dev>
References: <27504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27504#issuecomment-320433086
X-GitHub-Login: hectorj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Restarting the `dbus` service allows `dnsmasq` to start, no need for a full reboot.

Could this be done automatically when the dnsmasq service is first installed ?
