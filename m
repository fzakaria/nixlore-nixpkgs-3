From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsPackagesNg doesn't seem to install bin folder
Date: Tue, 16 Jun 2020 10:29:41 +0000
Message-ID: <43521.c644679304@nixpkgs.nixlore.dev>
In-Reply-To: <43521@nixpkgs.nixlore.dev>
References: <43521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43521#issuecomment-644679304
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an intentional difference: The `emacsPackagesNg` package contains _only_ the Emacs mode. Projects that have other components should be packaged separately; for example, there is a `cask` package.
