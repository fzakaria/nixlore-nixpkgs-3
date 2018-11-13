From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add support for burp client/server services
Date: Tue, 13 Nov 2018 23:08:05 +0000
Message-ID: <48762.c438473084@nixpkgs.nixlore.dev>
In-Reply-To: <48762@nixpkgs.nixlore.dev>
References: <48762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48762#issuecomment-438473084
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All points but the throttling have been addressed. I'm unsure how to proceed on that front.  
By default systemd already gives up after repeated unsuccessful starts.
