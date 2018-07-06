From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: warning about inetutils vs net-tools ifconfig behaving differently
Date: Fri, 06 Jul 2018 08:32:00 +0000
Message-ID: <43105.c402965984@nixpkgs.nixlore.dev>
In-Reply-To: <43105@nixpkgs.nixlore.dev>
References: <43105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43105#issuecomment-402965984
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried using the busybox telnet version but seems like it lacks the "-e" flag required by mininet hence I ended up wrapping the telnet binary `makeWrapper ${pkgs.telnet}/bin/telnet $out/bin/telnet`
