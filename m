From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tinc: Configuring a hostname as the Address fails
Date: Fri, 20 Sep 2019 15:12:39 +0000
Message-ID: <66432.c533594109@nixpkgs.nixlore.dev>
In-Reply-To: <66432@nixpkgs.nixlore.dev>
References: <66432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66432#issuecomment-533594109
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

DNS resolution seems to work with `services.tinc.networks.*.chroot = false`.
