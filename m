From: "johbo" <johbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Pass platform specific find flags for executables (needed by darwin)
Date: Sat, 05 Sep 2015 11:49:40 +0000
Message-ID: <9666.c137946839@nixpkgs.nixlore.dev>
In-Reply-To: <9666@nixpkgs.nixlore.dev>
References: <9666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9666#issuecomment-137946839
X-GitHub-Login: johbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing this, going to create a new pull request which targets staging.

Just for the record: Found out that find in packages can already come out of the findutils derivation, so it's not the darwin one and can work without the change.
