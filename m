From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: R's Sweave.sty not accessible to texlive
Date: Wed, 18 Jan 2017 20:38:37 +0000
Message-ID: <21952.c273594581@nixpkgs.nixlore.dev>
In-Reply-To: <21952@nixpkgs.nixlore.dev>
References: <21952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21952#issuecomment-273594581
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`texlive.combine` is a huge wrapper-builder that aggregates all the packages passed to it (and adds lots of magic to make it all work together, mostly).  I do **not** think that changing it directly would be easier.
