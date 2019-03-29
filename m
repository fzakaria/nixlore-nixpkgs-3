From: "bricewge" <bricewge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/deluge: add autFile, config and port options
Date: Fri, 29 Mar 2019 17:28:30 +0000
Message-ID: <58552.c478083455@nixpkgs.nixlore.dev>
In-Reply-To: <58552@nixpkgs.nixlore.dev>
References: <58552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58552#issuecomment-478083455
X-GitHub-Login: bricewge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I changed it to the current config default location `/var/lib/deluge/.config/deluge`, similar to how it is done in the transmission service.
