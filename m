From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Opera crashes when saving an image
Date: Thu, 22 Nov 2018 13:06:22 +0000
Message-ID: <47968.c441025243@nixpkgs.nixlore.dev>
In-Reply-To: <47968@nixpkgs.nixlore.dev>
References: <47968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47968#issuecomment-441025243
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not near my computer at the moment. What error does the build fail with? One thing I see that is wrong with the expression is that the `installPhase` is overridden without running the pre and post hooks.
