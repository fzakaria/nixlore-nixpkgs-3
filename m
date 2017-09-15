From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] network-manager: 1.6.2 -> 1.8.2
Date: Fri, 15 Sep 2017 01:40:32 +0000
Message-ID: <29375.c329653939@nixpkgs.nixlore.dev>
In-Reply-To: <29375@nixpkgs.nixlore.dev>
References: <29375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29375#issuecomment-329653939
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hum actually when trying to setup my vpn so maybe an override for modprobe might be required ? 
I am getting the source to check.
```
sept. 15 10:33:30 jedha ipsec_starter[3087]: 
sept. 15 10:33:32 jedha NetworkManager[716]: Starting strongSwan 5.6.0 IPsec [starter]...
sept. 15 10:33:32 jedha NetworkManager[716]: Loading config setup
sept. 15 10:33:32 jedha NetworkManager[716]: Loading conn 'nm-ipsec-l2tp-3205'
sept. 15 10:33:32 jedha ipsec_starter[3217]: Starting strongSwan 5.6.0 IPsec [starter]...
sept. 15 10:33:32 jedha ipsec_starter[3217]: Loading config setup
sept. 15 10:33:32 jedha ipsec_starter[3217]: Loading conn 'nm-ipsec-l2tp-3205'
sept. 15 10:33:32 jedha NetworkManager[716]: sh: modprobe : commande introuvable
sept. 15 10:33:32 jedha NetworkManager[716]: sh: modprobe : commande introuvable
sept. 15 10:33:32 jedha NetworkManager[716]: sh: modprobe : commande introuvable
sept. 15 10:33:32 jedha NetworkManager[716]: sh: modprobe : commande introuvable
sept. 15 10:33:32 jedha NetworkManager[716]: sh: modprobe : commande introuvable
sept. 15 10:33:32 jedha NetworkManager[716]: found netkey IPsec stack
sept. 15 10:33:32 jedha ipsec_starter[3217]: found netkey IPsec stack
sept. 15 10:33:32 jedha ipsec_starter[3233]: Attempting to start charon...
```
