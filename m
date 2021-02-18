From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add x2goserver module
Date: Thu, 18 Feb 2021 00:40:56 +0000
Message-ID: <65283.c780949983@nixpkgs.nixlore.dev>
In-Reply-To: <65283@nixpkgs.nixlore.dev>
References: <65283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65283#issuecomment-780949983
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't it a bit odd namespacing-wise that this systemd-managed server is in `.programs`? I believe usually client/non-stateful software are in `programs.` and services get a top-level, e.g. `services.x2go-server`.
