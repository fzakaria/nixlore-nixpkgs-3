From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: Update to latest release 2014.20140927
Date: Mon, 13 Oct 2014 20:13:03 +0000
Message-ID: <4507.c58947941@nixpkgs.nixlore.dev>
In-Reply-To: <4507@nixpkgs.nixlore.dev>
References: <4507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4507#issuecomment-58947941
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should remove `pidginlatex` (not `pidginlatexSF`). There is no successful hydra build available.

Maybe we could also rename `pidginlatexSF` to `pidginlatex`? If I understand this correctly `SF` just mean sourceforge

CC: @edolstra @Phreedom
