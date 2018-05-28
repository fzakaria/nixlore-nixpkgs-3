From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linking frameworks on macOS fails in sandboxed mode
Date: Mon, 28 May 2018 21:04:29 +0000
Message-ID: <41099.c392603194@nixpkgs.nixlore.dev>
In-Reply-To: <41099@nixpkgs.nixlore.dev>
References: <41099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41099#issuecomment-392603194
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 Ah I see, thank you very much for your explanation.

1) I can't possibly patch all places where tmp is used within the build of dmd. Isn't there a way to prevent multiple build users?
I don't think that has anything to do with enableParallelBuilding right?

2) What to do with the sandboxing issue? Should this bug stay open or is there already another bug?
