From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: /etc/ethertypes missing
Date: Wed, 05 Jun 2019 16:51:02 +0000
Message-ID: <58200.c499165916@nixpkgs.nixlore.dev>
In-Reply-To: <58200@nixpkgs.nixlore.dev>
References: <58200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58200#issuecomment-499165916
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone suffering from this, the workaround is: `environment.etc.ethertypes.source = "${pkgs.iptables}/etc/ethertypes";`
