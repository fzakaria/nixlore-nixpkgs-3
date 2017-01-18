From: "Hodapp87" <Hodapp87@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: R's Sweave.sty not accessible to texlive
Date: Wed, 18 Jan 2017 19:34:14 +0000
Message-ID: <21952.c273577050@nixpkgs.nixlore.dev>
In-Reply-To: <21952@nixpkgs.nixlore.dev>
References: <21952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21952#issuecomment-273577050
X-GitHub-Login: Hodapp87
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does texlive run through a wrapper? Would it be any simpler to optionally modify that wrapper to include R's LaTeX dependencies in one of the environment variables that texlive uses?
