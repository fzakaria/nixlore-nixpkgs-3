From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Kdeconnect: add sshfs dependency and provide NixOS module
Date: Mon, 31 Jul 2017 21:02:29 +0000
Message-ID: <27806.c319195560@nixpkgs.nixlore.dev>
In-Reply-To: <27806@nixpkgs.nixlore.dev>
References: <27806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27806#issuecomment-319195560
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should have tried to install sshfs before modifying the package. Sorry for that!

Hmm, but isn't kdeconnectd a service? It's running in the background as daemon, for me that sounds like a service :D Yeah it would be more like a user service. 

My initial intention for this pr was that kdeconnect could not find my android device.Luckily I remembered that Nixos has a firewall and the ports for kdeconnect needs to be opened. This should at least be documented (required open ports and how).
