From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] acme-dns: init at 0.8
Date: Sun, 19 Apr 2020 22:33:42 +0000
Message-ID: <83474.c616236528@nixpkgs.nixlore.dev>
In-Reply-To: <83474@nixpkgs.nixlore.dev>
References: <83474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83474#issuecomment-616236528
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased now that #85503 has been merged; diff should hopefully be much less intimidating now. It still touches the ACME module, so I can understand holding off until it's been reworked, though it shouldn't change behaviour at all for anyone not already using DNS-01 validation and mostly just introduces a new code path for acme-dns.

@GrahamcOfBorg test acme acme-dns
