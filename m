From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create NixTeX
Date: Thu, 27 Aug 2015 16:15:23 +0000
Message-ID: <287.c135482203@nixpkgs.nixlore.dev>
In-Reply-To: <287@nixpkgs.nixlore.dev>
References: <287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287#issuecomment-135482203
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another option would be to use a Fedora SRPM as the source, e.g. the file in https://kojipkgs.fedoraproject.org//packages/texlive/2015/4.20150728_r37987.fc24/src/ (it contains a snapshot of the tar.zx's). Although Nix doesn't support [multiple-output fixed-output derivations](https://github.com/NixOS/nix/blob/master/src/libexpr/primops.cc#L606).
