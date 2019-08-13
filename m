From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sip: do not build tools for non-default sip module
Date: Tue, 13 Aug 2019 12:27:49 +0000
Message-ID: <52968.c520813732@nixpkgs.nixlore.dev>
In-Reply-To: <52968@nixpkgs.nixlore.dev>
References: <52968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52968#issuecomment-520813732
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should have seen this when working on the `pyqt5` upgrade done in https://github.com/NixOS/nixpkgs/commit/c3839deddd3077ab7423bc3ce4f18e4d3aee78e5. I suppose that could be changed to use this approach if this is what upstream wants. IMO they should document this better though.
