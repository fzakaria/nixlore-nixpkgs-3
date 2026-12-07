From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-vcache: 3.2.0 -> 3.4.0
Date: Mon, 07 Dec 2026 17:17:05 +0000
Message-ID: <598507.c7490083355@nixpkgs.nixlore.dev>
In-Reply-To: <598507@nixpkgs.nixlore.dev>
References: <598507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598507#issuecomment-7490083355
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207171705.BoqPCp8_-KuFbYIs_9P0umuocHKQ8N8VSMjtK1GzSzU@z>

> ## ❌ `nixpkgs-review` result
> 
> Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))
> 
> Command: `nixpkgs-review pr 598507` Commit: [`93257134a07985a6d347102c8c42a49e8a55949f`](https://github.com/NixOS/nixpkgs/commit/93257134a07985a6d347102c8c42a49e8a55949f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/93257134a07985a6d347102c8c42a49e8a55949f..pull/598507/head)) Merge: [`405aaddb54e1c2f3f6bff9c28caf909582684a8b`](https://github.com/NixOS/nixpkgs/commit/405aaddb54e1c2f3f6bff9c28caf909582684a8b)
> 
> Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/47747769068/attempts/1
> ### `aarch64-darwin` (sandbox = true)
> ❌ 2 packages failed to build:

Do you need this for darwin? Since only the glitchtip package uses it and it's being used on linux only I would consider setting the platform to linux.
