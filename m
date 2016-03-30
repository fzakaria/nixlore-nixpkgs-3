From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: R library tikzDevice cannot create metrics dictionary
Date: Wed, 30 Mar 2016 07:52:25 +0000
Message-ID: <14303.c203303009@nixpkgs.nixlore.dev>
In-Reply-To: <14303@nixpkgs.nixlore.dev>
References: <14303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14303#issuecomment-203303009
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This error seems relatively clear: `File `preview.sty' not found.` &ndash; some texlive dependencies missing in the environment running the command, although I don't know where this particular environment you use is defined.
