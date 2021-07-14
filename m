From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions: refactor pnames and derivations headers
Date: Wed, 14 Jul 2021 12:22:17 +0000
Message-ID: <86430.c879845045@nixpkgs.nixlore.dev>
In-Reply-To: <86430@nixpkgs.nixlore.dev>
References: <86430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86430#issuecomment-879845045
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your work on this. A lot has happened since you opened, please start anew (I don't think a rebase in the git sense would work) on top of master.

- Unless there is a distinct "stable" packaging, "unstable" should indeed be removed from the `pname`. I think only `tilinggnome` is affected
- Unstable versions should start with the `unstable-` prefix. However, a lot of extensions have moved towards release numbers and a lot of packaged extensions have been removed, so a lot less are affected than before
- The `-extension` part in `pname` has already been done in #124295
