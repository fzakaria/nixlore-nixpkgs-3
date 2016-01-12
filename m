From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot connect with updated wpa_supplicant
Date: Tue, 12 Jan 2016 12:41:48 +0000
Message-ID: <8332.c170899874@nixpkgs.nixlore.dev>
In-Reply-To: <8332@nixpkgs.nixlore.dev>
References: <8332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8332#issuecomment-170899874
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm facing the same problem now.
Commenting or settting `n` to `CONFIG_TLSV12` doesn't work.

Downgrading `wpa_supplicant` to `2.3` makes the trick.
