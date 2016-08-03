From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: use --disable-setuid-sandbox by default
Date: Wed, 03 Aug 2016 18:12:34 +0000
Message-ID: <17485.c237321318@nixpkgs.nixlore.dev>
In-Reply-To: <17485@nixpkgs.nixlore.dev>
References: <17485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17485#issuecomment-237321318
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The sandbox binary still was required even for namespace sandboxes, but I don't know if that's still the case. So if that's the case it would make sense to not even compile it in anymore.
