From: "IanHollow" <IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] t3code: 0.1.8 -> 0.1.17
Date: Mon, 14 Dec 2026 05:48:52 +0000
Message-ID: <589125.c7689027573@nixpkgs.nixlore.dev>
In-Reply-To: <589125@nixpkgs.nixlore.dev>
References: <589125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589125#issuecomment-7689027573
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214054852.pMI7FYs99otJkt-owHLAP7yIKbma5NimeIwpUCiFPKs@z>

@iamanaws Thanks for working on the T3 Code update! I opened a small follow-up PR against your `pkgs/t3code` branch. It makes Finder launches use the same wrapper as terminal launches and adds metadata for the app bundle, supported platforms, and bundled native binaries. [iamanaws/nixpkgs#2](https://github.com/iamanaws/nixpkgs/pull/2)

I’ve tested the Linux build, and an Apple Silicon Finder launch is still on my list. Would you prefer to fold this into the 0.1.16 update or land it separately afterward?
