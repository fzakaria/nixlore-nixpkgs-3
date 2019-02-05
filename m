From: "lightdiscord" <lightdiscord@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ProtonMail Desktop-Bridge 1.1.0 segmentation fault
Date: Tue, 05 Feb 2019 13:13:53 +0000
Message-ID: <54457.c460633024@nixpkgs.nixlore.dev>
In-Reply-To: <54457@nixpkgs.nixlore.dev>
References: <54457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54457#issuecomment-460633024
X-GitHub-Login: lightdiscord
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@karolchmist I can't reproduce the segmentation fault issue with the current derivation. :disappointed:

@zfnmxt I managed to make the service work under systemd by using only the `--no-window` argument.
