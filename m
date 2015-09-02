From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: add pkgconfig as a runtime dependency
Date: Wed, 02 Sep 2015 13:10:10 +0000
Message-ID: <9604.c137070502@nixpkgs.nixlore.dev>
In-Reply-To: <9604@nixpkgs.nixlore.dev>
References: <9604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9604#issuecomment-137070502
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, you likely want to have `pkgconfig` during the extension build anyway, so why not add it in there explicitly. It isn't perfect, but that approach doesn't add `pkgconfig` to runtime closure.
