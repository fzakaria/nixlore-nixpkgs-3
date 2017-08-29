From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] channel.nix: Use filterSource to exclude unnecessary files from nixpkgs
Date: Tue, 29 Aug 2017 23:50:41 +0000
Message-ID: <23756.c325836807@nixpkgs.nixlore.dev>
In-Reply-To: <23756@nixpkgs.nixlore.dev>
References: <23756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23756#issuecomment-325836807
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any reason you didn't use `lib.filterSource` here?

Edit: erm, I mean `lib.cleanSource`, sorry 😄
