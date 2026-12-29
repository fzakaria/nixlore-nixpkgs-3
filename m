From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.opentelemetry-*: 1.43.0/0.64b0 -> 1.45.2/0.66b2
Date: Tue, 29 Dec 2026 16:22:46 +0000
Message-ID: <585167.c8192076452@nixpkgs.nixlore.dev>
In-Reply-To: <585167@nixpkgs.nixlore.dev>
References: <585167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585167#issuecomment-8192076452
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229162246.qPWhGWhHd4Gopd2yfppDbp1FgICnoNzT6dHLkUSSz4g@z>

I can rebase it and bump all the way to `1.46.2/0.67b2`, which is two weeks old now.

As far as I am aware, the OpenTelemetry Python API is relatively stable, and the individual instrumentation packages are not something you would interact with directly anyway. So it should be safe to upgrade, even if it means relaxing some deps. But it causes massive rebuilds so it needs to go through staging.
