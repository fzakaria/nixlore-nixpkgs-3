From: "Azulinho" <Azulinho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dnsmasq service fails to start (is not allowed to own the service "uk.org.thekelleys.dnsmasq")
Date: Thu, 19 Oct 2017 08:50:02 +0000
Message-ID: <27504.c337842441@nixpkgs.nixlore.dev>
In-Reply-To: <27504@nixpkgs.nixlore.dev>
References: <27504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27504#issuecomment-337842441
X-GitHub-Login: Azulinho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a similar issue, and restarting dbus is indeed enough.
looks like this is possible in systemd (yeay systemd)
https://stackoverflow.com/questions/38112638/can-systemd-automatically-restart-stop-dependent-services
