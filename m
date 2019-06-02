From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-wireguard-exporter: init at 2.0.1
Date: Sun, 02 Jun 2019 12:20:17 +0000
Message-ID: <62452.c498026179@nixpkgs.nixlore.dev>
In-Reply-To: <62452@nixpkgs.nixlore.dev>
References: <62452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62452#issuecomment-498026179
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After chatting with @WilliButz we decided that the use of a second peer for the wireguard testcase is probably not needed as we only check if the exporter properly retrieves metrics from the configured wireguard interface.
