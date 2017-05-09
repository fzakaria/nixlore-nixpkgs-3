From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unable to install pyside with nix on osx sierra
Date: Tue, 09 May 2017 09:07:50 +0000
Message-ID: <25619.c300105917@nixpkgs.nixlore.dev>
In-Reply-To: <25619@nixpkgs.nixlore.dev>
References: <25619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25619#issuecomment-300105917
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you need the QtDesigner Headers then you should add `qttools` to your buildInputs. I patched a while ago the submodule qttools for qt-5/5.8 to work on darwin.
