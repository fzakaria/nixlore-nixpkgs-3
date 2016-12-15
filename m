From: "joelmo" <joelmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium causes lots of audit messages in dmesg
Date: Thu, 15 Dec 2016 21:40:50 +0000
Message-ID: <13710.c267452350@nixpkgs.nixlore.dev>
In-Reply-To: <13710@nixpkgs.nixlore.dev>
References: <13710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13710#issuecomment-267452350
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not specific to NixOS see the bug posted by aszlig. Someone pointed out this commit to cause these to appear: https://chromium.googlesource.com/chromium/src/+/a75e8729dc917c0089a725e67fa2e9feaec0baef%5E%21/
It may be possible to revert and add as a patch.. But I don't know enough to know if that would work or even if its a good idea.
