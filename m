From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager with L2TP and IPSec VPN is tricky to configure under sway, and sometimes doesn't work
Date: Thu, 18 Jul 2019 18:28:36 +0000
Message-ID: <64965.c512933347@nixpkgs.nixlore.dev>
In-Reply-To: <64965@nixpkgs.nixlore.dev>
References: <64965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64965#issuecomment-512933347
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could add an option to networkmanager in the same way there's one for strongswan there `networking.networkmanager.enableStrongSwan`
