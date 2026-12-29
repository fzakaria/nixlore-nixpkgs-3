From: "Jerryx0709" <Jerryx0709@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] driftmusic: 1.7.0 -> 1.8.0
Date: Tue, 29 Dec 2026 17:24:51 +0000
Message-ID: <607686.c8193864685@nixpkgs.nixlore.dev>
In-Reply-To: <607686@nixpkgs.nixlore.dev>
References: <607686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607686#issuecomment-8193864685
X-GitHub-Login: Jerryx0709
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229172451.WM6Vb1oV5De7A66lZ0zBGA2tSw8fJOQ02eWG6ySGchY@z>

> I think there could be a race in the test suite

We should just test this and see if `dontUseCargoParallelTests=true` solves it
