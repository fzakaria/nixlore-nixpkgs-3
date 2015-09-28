From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot connect with updated wpa_supplicant
Date: Mon, 28 Sep 2015 16:50:04 +0000
Message-ID: <8332.c143801670@nixpkgs.nixlore.dev>
In-Reply-To: <8332@nixpkgs.nixlore.dev>
References: <8332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8332#issuecomment-143801670
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i know, but i had to try the bump ;)

i have tried to explicitly set `CONFIG_TLSV12=n`, still nothing... but the line `wlp3s0: RSN: PMKID mismatch - authentication server may have derived different MSK?!` disappeared.

see: http://pastebin.com/L5FGaqJb
