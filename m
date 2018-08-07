From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager 1.12.0 seems to not be able to connect to ethernet with e1000e
Date: Tue, 07 Aug 2018 07:51:25 +0000
Message-ID: <44537.c410967322@nixpkgs.nixlore.dev>
In-Reply-To: <44537@nixpkgs.nixlore.dev>
References: <44537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44537#issuecomment-410967322
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some odd fields in the file in `/etc/NetworkManager/system-connections/` seems to have caused this. But I don't know what exactly. But I made a new connection which worked, then I dropped the old one and renamed the new one.
