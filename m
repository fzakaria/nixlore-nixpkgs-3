From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-wireguard-exporter: init at 2.0.1
Date: Sun, 02 Jun 2019 15:21:29 +0000
Message-ID: <62452.c498040382@nixpkgs.nixlore.dev>
In-Reply-To: <62452@nixpkgs.nixlore.dev>
References: <62452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62452#issuecomment-498040382
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After deploying this onto some more of my machines I realized that this exporter will break if the peer's endpoint address is an IPv6 address. I've declared this as WIP for now and try to fix it later that day.
