From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Splitting Calligra Suite into multiple packages
Date: Fri, 14 Aug 2015 20:02:33 +0000
Message-ID: <9238.c131221306@nixpkgs.nixlore.dev>
In-Reply-To: <9238@nixpkgs.nixlore.dev>
References: <9238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9238#issuecomment-131221306
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The mechanism for producing multiple outputs is relatively simple: you define `outputs = [ "foo" "bar" ];` and then you put stuff into `$foo` and `$bar` directories. You can have a look at `mesa_noglu`, for example.
