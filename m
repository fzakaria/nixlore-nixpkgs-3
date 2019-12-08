From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go: do not replace path to zoneinfo.zip and mime.types
Date: Sun, 08 Dec 2019 05:29:18 +0000
Message-ID: <75013.c562914546@nixpkgs.nixlore.dev>
In-Reply-To: <75013@nixpkgs.nixlore.dev>
References: <75013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75013#issuecomment-562914546
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it works locally for me. Can you please fix the commit, it should `go: do not replace path to mime.types`. It must start with `go: ` (see [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md)) and the rest is for consistency. Please also update the title of the PR to reflect the change.

Once that's done, I'll submit it for build by ofborg and test locally on Linux/Mac.
