From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.markdown: 2.6.10 -> 3.0.1
Date: Fri, 14 Dec 2018 17:44:22 +0000
Message-ID: <52058.c447399091@nixpkgs.nixlore.dev>
In-Reply-To: <52058@nixpkgs.nixlore.dev>
References: <52058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52058#issuecomment-447399091
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This causes way too much breakage: `flask-api`, `Nikola`, `pelican`, ...
Therefore, we will not merge this as is but might include it in the next set of major Python upgrades.
cc @FRidh
