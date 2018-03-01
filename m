From: "netixx" <netixx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: improved behavior with networking.enableIPv6=false
Date: Thu, 01 Mar 2018 18:09:19 +0000
Message-ID: <35841.c369679512@nixpkgs.nixlore.dev>
In-Reply-To: <35841@nixpkgs.nixlore.dev>
References: <35841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35841#issuecomment-369679512
X-GitHub-Login: netixx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think patching `genericNerwork` is best because it applies ipv6 de-activation everywhere it's needed, but that what is giving me trouble... Maybe there is a better way ?
