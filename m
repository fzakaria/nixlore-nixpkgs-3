From: "Qyriad" <Qyriad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: espanso: re-sign with stable identifier so macOS Accessibility persists across rebuilds
Date: Mon, 28 Dec 2026 20:36:17 +0000
Message-ID: <517790.c8163539433@nixpkgs.nixlore.dev>
In-Reply-To: <517790@nixpkgs.nixlore.dev>
References: <517790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/517790#issuecomment-8163539433
X-GitHub-Login: Qyriad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228203617.U4qdEhr_b2lHTgNTVDPy3yWBZTdflanR9WlDrJaXv34@z>

We could have a stable [self-signed certificate](https://gregoryszorc.com/docs/apple-codesign/stable/apple_codesign_certificate_management.html#using-a-self-signed-certificate) in Nixpkgs, or potentially deterministically generate one.
