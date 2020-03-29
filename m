From: "monkeyiq" <monkeyiq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/filesender init
Date: Sun, 29 Mar 2020 02:30:48 +0000
Message-ID: <83077.c605548881@nixpkgs.nixlore.dev>
In-Reply-To: <83077@nixpkgs.nixlore.dev>
References: <83077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83077#issuecomment-605548881
X-GitHub-Login: monkeyiq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am making a move toward allowing simpler local authentication if desired
https://github.com/filesender/filesender/pull/761

This will still use SimpleSAMLphp but will authenticate against hashed passwords from the same database that filesender already needs. I don't have a web interface in FileSender for managing passwords yet, that should drop soon. This setup should become easier over time as I intend to upstream the SimpleSAMLphp module from the above PR.
