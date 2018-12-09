From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: monero compiled without hidapi breaks ledger nano s connection
Date: Sun, 09 Dec 2018 14:54:50 +0000
Message-ID: <51726.c445544337@nixpkgs.nixlore.dev>
In-Reply-To: <51726@nixpkgs.nixlore.dev>
References: <51726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51726#issuecomment-445544337
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, monerod *does* need hidapi. I've opened a PR to fix this.
