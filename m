From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wine: support on Darwin
Date: Tue, 26 Jul 2016 20:37:54 +0000
Message-ID: <8849.c235397484@nixpkgs.nixlore.dev>
In-Reply-To: <8849@nixpkgs.nixlore.dev>
References: <8849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8849#issuecomment-235397484
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It can be. It can run 64-bit and mixed `*.exe`s, but our default is 32-bit only, as it covers most use cases and the mixed one has a really huge closure. (EDIT: I did utilize that recently on Linux; I know very little about wine on other platforms.)
