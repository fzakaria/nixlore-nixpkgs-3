From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Slow boot due to dhcpcd (tracking issue)
Date: Fri, 24 Jul 2020 06:32:50 +0000
Message-ID: <60900.c663368979@nixpkgs.nixlore.dev>
In-Reply-To: <60900@nixpkgs.nixlore.dev>
References: <60900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60900#issuecomment-663368979
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should no longer because of network.target, what is your biggest time consumer in `systemd-analyze plot > /tmp/services.svg`?
