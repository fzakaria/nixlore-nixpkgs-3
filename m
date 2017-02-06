From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why are there two wpa_supplicant option sets?
Date: Mon, 06 Feb 2017 08:18:17 +0000
Message-ID: <22401.c277611749@nixpkgs.nixlore.dev>
In-Reply-To: <22401@nixpkgs.nixlore.dev>
References: <22401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22401#issuecomment-277611749
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@globin Let me know if I can help. I already had a brief look at it [1], but I'm not so sure how to handle the reported issue that wpa_supplicant does not restart on resume. On the one hand I'd like to keep the per-device activation, and therefore I think udev is the right tool, on the other hand your solution from wpa_supplicant.nix seems to work more reliably at the moment. As I said, let me know, I'm very happy to help.

[1] https://github.com/ts468/nixpkgs/tree/supplicant
