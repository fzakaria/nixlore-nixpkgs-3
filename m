From: "jbiel" <jbiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: Fix updater patch to align with the new updater
Date: Wed, 16 Dec 2026 05:21:12 +0000
Message-ID: <596428.c7760218081@nixpkgs.nixlore.dev>
In-Reply-To: <596428@nixpkgs.nixlore.dev>
References: <596428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596428#issuecomment-7760218081
X-GitHub-Login: jbiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216052112.uM2wmt4yABBgXpkXw570Q0VmllB9tv9rxWt0V5lFOkU@z>

It seems this hasn't been backported to `26.11`? The current version (`1.0.171`) in that release channel is broken in a way that would be fixed by this PR.

Edit: nevermind, I see the backport PR now
