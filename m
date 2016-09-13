From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Debug symbols not available despite following manual
Date: Tue, 13 Sep 2016 20:48:32 +0000
Message-ID: <18538.c246819029@nixpkgs.nixlore.dev>
In-Reply-To: <18538@nixpkgs.nixlore.dev>
References: <18538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18538#issuecomment-246819029
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~The canonical way to enable the symbols in a package is to set `separateDebugInfo = true;` (instead of changing `outputs` and `buildInputs`). Still, I believe your changes had (almost) the same effect.~~

> What did I do wrong here?

Do you have `libffi` in `systemPackages`?
