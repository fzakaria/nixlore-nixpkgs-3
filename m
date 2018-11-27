From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bees: init at 0.6.1; nixos/modules: services.bees init
Date: Tue, 27 Nov 2018 00:00:43 +0000
Message-ID: <48423.c441846491@nixpkgs.nixlore.dev>
In-Reply-To: <48423@nixpkgs.nixlore.dev>
References: <48423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48423#issuecomment-441846491
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's presently a dirt-simple/minimal test that only verifies that deduplication takes place (and makes assumptions about timing/performance without any leniency/flexibility) -- but 923a3e4970226293e4698e44e3e5d5ccf7487603 proves the concept that we *can* test this without unreasonable delay/resource usage/etc.
