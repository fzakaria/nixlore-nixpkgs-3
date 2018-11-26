From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bees: init at 0.6.1; nixos/modules: services.bees init
Date: Mon, 26 Nov 2018 00:26:33 +0000
Message-ID: <48423.c441487917@nixpkgs.nixlore.dev>
In-Reply-To: <48423@nixpkgs.nixlore.dev>
References: <48423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48423#issuecomment-441487917
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do think a NixOS test for this is possible. TBD whether runtime will be reasonable, even with a tiny test filesystem, particularly for reliably detecting failures. Might be a win in terms of perf if we call it a success as soon as any deduplication takes place, rather than waiting for the test content to be fully deduplicated.
