From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bees: init at 0.6.1; nixos/modules: services.bees init
Date: Mon, 26 Nov 2018 05:00:26 +0000
Message-ID: <48423.c441519637@nixpkgs.nixlore.dev>
In-Reply-To: <48423@nixpkgs.nixlore.dev>
References: <48423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48423#issuecomment-441519637
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Might be a win in terms of perf if we call it a success as soon as any deduplication takes place

As long as we don't want to check it doesn't deduplicate more than it should according to configuration,
