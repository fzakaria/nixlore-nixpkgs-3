From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pythonPackages: new and updates
Date: Tue, 05 Sep 2017 12:52:47 +0000
Message-ID: <29017.r60587266@nixpkgs.nixlore.dev>
In-Reply-To: <29017@nixpkgs.nixlore.dev>
References: <29017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29017#pullrequestreview-60587266
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Can you move the expressions into their own files (see the header of `python-packages.nix`) and use `fetchPypi` where possible.
