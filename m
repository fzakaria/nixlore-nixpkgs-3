From: "bbarker" <bbarker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Agda can't find standard library modules
Date: Thu, 16 Apr 2020 17:42:28 +0000
Message-ID: <62546.c614796770@nixpkgs.nixlore.dev>
In-Reply-To: <62546@nixpkgs.nixlore.dev>
References: <62546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62546#issuecomment-614796770
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately I wasn't able to get any of the suggested workarounds here working myself. However, I was able to use `agda-pkg` in a `nix-shell` environment to get things running. Here's my template repository: https://github.com/bbarker/LearningAgda. I hope others might find it useful in the meantime, and any feedback you have is welcome.
