From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS Live media on Dell XPS 15 9570. 18.09 and 19.09pre won't boot. 17.09 boots but cannot start display manager.
Date: Thu, 28 Feb 2019 12:18:40 +0000
Message-ID: <56514.c468252151@nixpkgs.nixlore.dev>
In-Reply-To: <56514@nixpkgs.nixlore.dev>
References: <56514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56514#issuecomment-468252151
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could install NixOS from the installer in text mode to at least get a running system on it to experiment with. Just skip the `systemctl start display-manager` and proceed as if you picked the minimal installer.

For getting graphics running later on, going Intel-only and switching to an nvidia configuration once the Xserver is running seemed to work on an [XPS 15 9560](https://github.com/NixOS/nixpkgs/issues/24711#issuecomment-300718852) some time ago.
