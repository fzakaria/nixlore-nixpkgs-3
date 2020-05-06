From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant: 0.109.0 -> 0.109.6
Date: Wed, 06 May 2020 06:41:31 +0000
Message-ID: <86407.c624470362@nixpkgs.nixlore.dev>
In-Reply-To: <86407@nixpkgs.nixlore.dev>
References: <86407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86407#issuecomment-624470362
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disabled tests on macOS since upstream also only tests on Linux and there might be even more race conditions.
