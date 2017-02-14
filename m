From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-daemon: default useSandbox to true
Date: Tue, 14 Feb 2017 19:57:26 +0000
Message-ID: <22767.c279817859@nixpkgs.nixlore.dev>
In-Reply-To: <22767@nixpkgs.nixlore.dev>
References: <22767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22767#issuecomment-279817859
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I'd like for it to become compulsory eventually (once we resolve the performance issues and the darwin sandbox problems), because those types of failures are generally quiet and very hard to diagnose, and I'd rather spend my time packaging rather than struggling with cmake's arcane rules for reaching into all sorts of places it shouldn't be looking.
