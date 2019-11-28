From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.owl: init at 0.7.1
Date: Thu, 28 Nov 2019 19:52:01 +0000
Message-ID: <74274.c559592811@nixpkgs.nixlore.dev>
In-Reply-To: <74274@nixpkgs.nixlore.dev>
References: <74274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74274#issuecomment-559592811
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Owl itself has the same issue with SSE-related flags, so it might make more sense to set `platforms` to `x86_64` rather than make all these changes manually.
