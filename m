From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.matplotlib: put tests in separate output
Date: Tue, 25 Oct 2016 20:44:49 +0000
Message-ID: <19870.c256170224@nixpkgs.nixlore.dev>
In-Reply-To: <19870@nixpkgs.nixlore.dev>
References: <19870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19870#issuecomment-256170224
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm, unfortunately this isn't working yet for matplotlib. The tests (`installCheckPhase`) is apparently run after fixup. I thought it was between install and fixup.
