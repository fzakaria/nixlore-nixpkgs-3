From: "alexbakker" <alexbakker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-networkd: Generated network configuration breaks resolved DBus API
Date: Sun, 13 Oct 2019 17:13:36 +0000
Message-ID: <18962.c541437098@nixpkgs.nixlore.dev>
In-Reply-To: <18962@nixpkgs.nixlore.dev>
References: <18962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18962#issuecomment-541437098
X-GitHub-Login: alexbakker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somehow, this now also causes the loopback interface to lose its configuration when resuming the machine from suspend. Disabling ``99-main`` as mentioned fixes this.
