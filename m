From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: don't remove luatex from packages that require it.
Date: Mon, 19 Feb 2018 16:37:31 +0000
Message-ID: <33698.c366745246@nixpkgs.nixlore.dev>
In-Reply-To: <33698@nixpkgs.nixlore.dev>
References: <33698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33698#issuecomment-366745246
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you very much for your response @vcunat, and for all you do! :+1:

Part of the motivation for this PR is that in absence of large amounts of maintainer time it seems best to follow upstream for minimal surprises or breakage due to our modifications (unless there is a pressing reason to do otherwise, which I was unsure was the case).

The rebuild frequency was not something I had considered--that is, if this adds dependencies to a number of packages how likely/frequently will large texlive packages need to be rebuilt?

That is not something I'm sure how to answer reasonably. Hmm.
