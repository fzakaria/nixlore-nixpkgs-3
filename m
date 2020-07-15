From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_networkmanager:_1.22.10_=E2=86=92_1.26.0?=
Date: Wed, 15 Jul 2020 01:46:03 +0000
Message-ID: <87286.c658497518@nixpkgs.nixlore.dev>
In-Reply-To: <87286@nixpkgs.nixlore.dev>
References: <87286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87286#issuecomment-658497518
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Changes](https://gitlab.freedesktop.org/NetworkManager/NetworkManager/-/blob/1.26.0/NEWS#L1-42) look mostly good but I am not sure what this means for us:


> * Add a new build option 'firewalld-zone'; when enabled,
>   NetworkManager installs a firewalld zone for connection sharing and
>   puts interfaces using IPv4 or IPv6 shared mode in this zone during
>   activation. **The option is enabled by default.**
>   Note that NetworkManager still calls to iptables to enable
>   masquerading and open needed ports for DHCP and DNS. The new option
>   is useful on systems using firewalld with the nftables backend,
>   where the iptables rules would not be sufficient.
>
