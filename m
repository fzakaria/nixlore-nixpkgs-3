From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: Fix CVE-2018-17082 (release-18.09)
Date: Sun, 18 Nov 2018 15:56:44 +0000
Message-ID: <50505.c439703187@nixpkgs.nixlore.dev>
In-Reply-To: <50505@nixpkgs.nixlore.dev>
References: <50505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50505#issuecomment-439703187
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@timokau Thank you for the test! So the error on x86_64 is likely not a problem, it's postgresql failing to start, so very unlikely to be caused by this PR (unless postgresql depends on php somehow) :)

So I guess that's waiting on the discussion from https://github.com/NixOS/nixpkgs/pull/50511
