From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CI: PRs with `Assisted-by:` commits are (wrongly) labelled `llm-assisted`
Date: Tue, 15 Dec 2026 01:05:06 +0000
Message-ID: <602126.c7719481730@nixpkgs.nixlore.dev>
In-Reply-To: <602126@nixpkgs.nixlore.dev>
References: <602126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/602126#issuecomment-7719481730
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-init should be exempt from this labeling, see https://github.com/NixOS/nixpkgs/blob/48ecf945996f9350430c5aa9eae65a32e91c104c/ci/github-script/bot.ts#L423.
