From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] Revert "bazel: drop absolute Python path"
Date: Thu, 25 Jul 2019 06:04:37 +0000
Message-ID: <65137.c514909658@nixpkgs.nixlore.dev>
In-Reply-To: <65137@nixpkgs.nixlore.dev>
References: <65137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65137#issuecomment-514909658
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This would break promise that Bazel gives about reproducibility. When in `buildBazelPackage` Nix ensures it for us but otherwise we'd be better not touching it...

I see. I'll get you a sample project sometime next week.
