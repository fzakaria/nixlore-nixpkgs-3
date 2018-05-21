From: "cbarrett" <cbarrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add nix->plist serialization functions
Date: Mon, 21 May 2018 19:02:44 +0000
Message-ID: <40508.c390750600@nixpkgs.nixlore.dev>
In-Reply-To: <40508@nixpkgs.nixlore.dev>
References: <40508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40508#issuecomment-390750600
X-GitHub-Login: cbarrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably the least lossy way to encode a date in JSON to a string following ISO8601. For data I'd suggest an array of bytes (or words) encoded as hex digits? So for bytes that's two digits, for 4-byte word that's 8 digits.
