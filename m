From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libgcc_s is from bootstrap tools??
Date: Tue, 30 Oct 2018 20:09:39 +0000
Message-ID: <36947.c434451068@nixpkgs.nixlore.dev>
In-Reply-To: <36947@nixpkgs.nixlore.dev>
References: <36947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36947#issuecomment-434451068
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased the glibc fix, since it had conflicts.  Why do bootstrap tool bundles need updating for this, again?
I'm all in favor of doing so but not sure why the two are connected.

If/when we merge this we may wish to include immediately also pick the commit from @dezgeg that removes the treewide kludgery that works around the issues this resolves.
