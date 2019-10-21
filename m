From: "dminuoso" <dminuoso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fail2ban is not adding iptables rules
Date: Mon, 21 Oct 2019 15:47:17 +0000
Message-ID: <51584.c544577158@nixpkgs.nixlore.dev>
In-Reply-To: <51584@nixpkgs.nixlore.dev>
References: <51584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51584#issuecomment-544577158
X-GitHub-Login: dminuoso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out you had to explicitly name an `action` e.g. `action=iptables-multiport`. @aanderse  and @kledis - can confirm that fail2ban correctly works.
