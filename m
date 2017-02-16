From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-init NixOS module: fix (I think) race condition with network
Date: Thu, 16 Feb 2017 16:04:51 +0000
Message-ID: <22869.c280373706@nixpkgs.nixlore.dev>
In-Reply-To: <22869@nixpkgs.nixlore.dev>
References: <22869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22869#issuecomment-280373706
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm @edolstra okay, I added `RemainAfterExit = true` since it doesn't seem like it'll hurt anything and is probably right. We okay to merge?
