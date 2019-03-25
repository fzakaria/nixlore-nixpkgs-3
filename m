From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: 0.22.0 -> 0.24.0
Date: Mon, 25 Mar 2019 22:41:32 +0000
Message-ID: <58147.c476405409@nixpkgs.nixlore.dev>
In-Reply-To: <58147@nixpkgs.nixlore.dev>
References: <58147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58147#issuecomment-476405409
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Exit codes higher than 128 are usually from signals, 134-128 = 6 is `SIGABRT`. Do you know what command is aborting? Is it nix itself or one of the bazel commands?
