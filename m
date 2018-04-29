From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notary: fix build
Date: Sun, 29 Apr 2018 22:23:55 +0000
Message-ID: <39684.c385286651@nixpkgs.nixlore.dev>
In-Reply-To: <39684@nixpkgs.nixlore.dev>
References: <39684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39684#issuecomment-385286651
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yeah you're absolutely right, I guess this is because `buildGoPackage` doesn't watch for the `make` files.
I'll try to fix this tomorrow, but now I have to get some sleep :-)
