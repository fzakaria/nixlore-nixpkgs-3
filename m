From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chkrootkit: some tests result show INFECTED.
Date: Thu, 28 Dec 2017 23:21:30 +0000
Message-ID: <33091.c354373341@nixpkgs.nixlore.dev>
In-Reply-To: <33091@nixpkgs.nixlore.dev>
References: <33091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33091#issuecomment-354373341
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, using `coreutils.override { singleBinary = false; }` fixes a number of those tools being detected as 'INFECTED'.

I think in general this tool is not particularly suited for NixOS as-is, interpret the results with copious quantities of salt :).
