From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.magic-wormhole: 0.10.5 -> 0.11.2
Date: Tue, 20 Nov 2018 17:17:01 +0000
Message-ID: <50634.c440355193@nixpkgs.nixlore.dev>
In-Reply-To: <50634@nixpkgs.nixlore.dev>
References: <50634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50634#issuecomment-440355193
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reading a few threads, seems to be a problem with sandbox builds on darwin, even the darwin builders don't run with sandboxing enabled anymore. Tested on darwin (without sandbox) and Linux (with sandbox).
Rebased and I believe is ready to be merged.
