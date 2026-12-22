From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eudev: 3.3.1 -> 3.3.2
Date: Tue, 22 Dec 2026 02:48:10 +0000
Message-ID: <603284.c7934844597@nixpkgs.nixlore.dev>
In-Reply-To: <603284@nixpkgs.nixlore.dev>
References: <603284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603284#issuecomment-7934844597
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, the issue is with nixpkgs-review-gha/GitHub CI. The `intel-oneapi-toolkit` build depends on `bwrap` because Intels installer is... creative, and GitHub's CI runners don't grant the required caps for `bwrap` to run
