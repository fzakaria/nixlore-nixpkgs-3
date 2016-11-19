From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Build all derivations on Linux, unless specified otherwise
Date: Sat, 19 Nov 2016 13:17:15 +0000
Message-ID: <19990.c261713344@nixpkgs.nixlore.dev>
In-Reply-To: <19990@nixpkgs.nixlore.dev>
References: <19990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19990#issuecomment-261713344
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar: why do you think a separate jobset is needed? This can only add new builds, not break anything, right?
