From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: R's Sweave.sty not accessible to texlive
Date: Wed, 18 Jan 2017 17:59:15 +0000
Message-ID: <21952.c273551050@nixpkgs.nixlore.dev>
In-Reply-To: <21952@nixpkgs.nixlore.dev>
References: <21952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21952#issuecomment-273551050
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it might work to have a simple symlink package with the additional attributes from your commit (i.e. without changing R altogether).
