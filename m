From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enable split-output builds for all haskellPackages
Date: Tue, 11 Jul 2017 13:40:25 +0000
Message-ID: <27196.c314446811@nixpkgs.nixlore.dev>
In-Reply-To: <27196@nixpkgs.nixlore.dev>
References: <27196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27196#issuecomment-314446811
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hopenssl errors have been there before; that is an issue with the new version requiring Cabal 1.24.x or later; it's not related to the changes made in this PR.
