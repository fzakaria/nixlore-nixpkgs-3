From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clisp: fails to build on Darwin
Date: Sat, 22 Oct 2016 16:03:58 +0000
Message-ID: <19088.c255536834@nixpkgs.nixlore.dev>
In-Reply-To: <19088@nixpkgs.nixlore.dev>
References: <19088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19088#issuecomment-255536834
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, this error is due to xindy depending on clisp, which is rather niche stuff in texlive. As a work-around, it's well possible that smaller parts than the full texlive may work. Docs: http://nixos.org/nixpkgs/manual/#sec-language-texlive
