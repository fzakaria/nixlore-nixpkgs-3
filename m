From: "codgician" <codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-webui: 0.14.1 -> 0.14.3
Date: Wed, 30 Dec 2026 14:27:49 +0000
Message-ID: <606374.c8224006719@nixpkgs.nixlore.dev>
In-Reply-To: <606374@nixpkgs.nixlore.dev>
References: <606374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606374#issuecomment-8224006719
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Merging this to get the v0.14.2/v0.14.3 security fixes out (`ENABLE_OTEL` is disabled by default; holding off on backporting to `release-26.11` until the `HTTPX2ClientInstrumentor` compatibility / #585167 situation is sorted out).

@NixOS/nixpkgs-merge-bot merge
