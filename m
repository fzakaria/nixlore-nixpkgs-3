From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: add StartLimitIntervalSec to unit config
Date: Tue, 08 Jan 2019 03:04:50 +0000
Message-ID: <50849.c452159220@nixpkgs.nixlore.dev>
In-Reply-To: <50849@nixpkgs.nixlore.dev>
References: <50849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50849#issuecomment-452159220
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, why do we need this option at all? Users can just set `serviceConfig.StartLimitIntervalSec`
