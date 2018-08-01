From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam cannot connect to friends network
Date: Wed, 01 Aug 2018 09:40:13 +0000
Message-ID: <44254.c409516251@nixpkgs.nixlore.dev>
In-Reply-To: <44254@nixpkgs.nixlore.dev>
References: <44254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44254#issuecomment-409516251
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Temporary fix is to launch `steam` with the flags `-nochatui -nofriendsui`, Steam should launch and use the old Friends list system.
