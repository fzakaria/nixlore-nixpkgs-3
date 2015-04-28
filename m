From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine: add 64 bit build and module
Date: Tue, 28 Apr 2015 16:27:45 +0000
Message-ID: <7604.c97127066@nixpkgs.nixlore.dev>
In-Reply-To: <7604@nixpkgs.nixlore.dev>
References: <7604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7604#issuecomment-97127066
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm somewhat hesitant to have a NixOS module with just overrides; user can just use e.g. `winesUnstable.wine32` to install needed version. Modules are usually used when there are other things to set up (e.g. `/etc` files or services).
