From: "stefanboca" <stefanboca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tangled-cli: init at 0.1.0
Date: Fri, 18 Dec 2026 20:52:18 +0000
Message-ID: <604155.c7853032597@nixpkgs.nixlore.dev>
In-Reply-To: <604155@nixpkgs.nixlore.dev>
References: <604155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604155#issuecomment-7853032597
X-GitHub-Login: stefanboca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `__darwinAllowLocalNetworking = true;` should fix the `aarch64-darwin` build, and `x86_64-linux` seems to have failed due to a networking error. I was able to get it to build locally:

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 604155`
Commit: `9a932d681eb4eb0450d89f2d3c2b064097dd4caa`

---
### `x86_64-linux`

  ✅ 1 package built:

- tangled-cli
