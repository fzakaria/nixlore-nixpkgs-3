From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nautilus: all files in sftp mountpoint are application/octet-stream
Date: Wed, 02 Oct 2019 13:08:56 +0000
Message-ID: <70236.c537484211@nixpkgs.nixlore.dev>
In-Reply-To: <70236@nixpkgs.nixlore.dev>
References: <70236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70236#issuecomment-537484211
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not getting everything being `applications-octet-stream` over an sftp connection.
Actually everything has the proper mime-types.

Though I can still reproduce a similar issue like https://github.com/NixOS/nixpkgs/issues/53631.

@emanueleperuffo What's your configuration.nix? 
(this might be one of those global environment things)
