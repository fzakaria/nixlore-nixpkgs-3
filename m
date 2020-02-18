From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mint: Pin to crystal 0.30 to fix build
Date: Tue, 18 Feb 2020 01:39:31 +0000
Message-ID: <80392.c587233598@nixpkgs.nixlore.dev>
In-Reply-To: <80392@nixpkgs.nixlore.dev>
References: <80392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80392#issuecomment-587233598
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah yeah the reason is just that before https://github.com/mint-lang/mint/commit/770e4a75c9d20d4cf1c204207b126a54bfa978a8 (in 0.7.1), it only supported crystal versions up to 0.30
