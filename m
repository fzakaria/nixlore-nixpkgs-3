From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TexLive: biber is not available
Date: Fri, 17 Jun 2016 20:16:02 +0000
Message-ID: <16294.c226870859@nixpkgs.nixlore.dev>
In-Reply-To: <16294@nixpkgs.nixlore.dev>
References: <16294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16294#issuecomment-226870859
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't see anything biber-related in texlive sources. Better than inherit `common.src`, you should fetch source from biber upstream, I think. There's a short note: http://tug.org/texlive/build.html#biber
