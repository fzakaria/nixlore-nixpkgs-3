From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Suggestion: add an aarch64 channel
Date: Fri, 03 Apr 2020 19:37:46 +0000
Message-ID: <83049.c608622488@nixpkgs.nixlore.dev>
In-Reply-To: <83049@nixpkgs.nixlore.dev>
References: <83049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83049#issuecomment-608622488
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those PRs will fix that issue:

 * https://github.com/NixOS/nixpkgs/pull/82886
 * https://github.com/NixOS/nixpkgs/pull/83249

* * *

The Mobile NixOS' system image depends on firefox, so it will end up being built at the very worst lagging a bit behind channel updates.
