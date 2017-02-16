From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-init NixOS module: fix (I think) race condition with network
Date: Thu, 16 Feb 2017 15:02:28 +0000
Message-ID: <22869.c280354484@nixpkgs.nixlore.dev>
In-Reply-To: <22869@nixpkgs.nixlore.dev>
References: <22869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22869#issuecomment-280354484
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran the VM test 100 times in a row and it didn't fail, but then I ran it again by hand and got the "wrong free space" error 😄
