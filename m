From: "joelmo" <joelmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.rpy2 doesn't install correctly
Date: Fri, 11 Nov 2016 06:03:55 +0000
Message-ID: <16485.c259887955@nixpkgs.nixlore.dev>
In-Reply-To: <16485@nixpkgs.nixlore.dev>
References: <16485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16485#issuecomment-259887955
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not know what variables you tried. I think R_HOME needs to point to some place where ggplot2 have been installed, it should be like PYTHONPATH.
