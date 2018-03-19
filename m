From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosquitto: 1.6.2 -> 1.6.3
Date: Mon, 19 Mar 2018 09:34:02 +0000
Message-ID: <36865.c374151400@nixpkgs.nixlore.dev>
In-Reply-To: <36865@nixpkgs.nixlore.dev>
References: <36865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36865#issuecomment-374151400
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think removing `services.mosquitto.dataDir` is the more invasive change and this covered by `rename.nix`
