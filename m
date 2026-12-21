From: "sarunint" <sarunint@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: muse-sounds-manager: hash mismatch in fixed-output derivation
Date: Mon, 21 Dec 2026 11:17:51 +0000
Message-ID: <582267.c7910291876@nixpkgs.nixlore.dev>
In-Reply-To: <582267@nixpkgs.nixlore.dev>
References: <582267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/582267#issuecomment-7910291876
X-GitHub-Login: sarunint
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, sorry this issue flew under my radar.

The derivation in 26.05 is outdated. (Yes, I simply forgot to backport it.) Now that 26.05 is EOL, I suggest you use 26.11, which I have already backported the latest version.
