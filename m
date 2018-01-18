From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rstudio: 1.1.383 -> 1.1.414
Date: Thu, 18 Jan 2018 07:23:27 +0000
Message-ID: <33901.c358560131@nixpkgs.nixlore.dev>
In-Reply-To: <33901@nixpkgs.nixlore.dev>
References: <33901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33901#issuecomment-358560131
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joncfoo What I tried to say is that rstudio seems not to come with `rsconnect` and `rmarkdown` anymore. We should install those packages by `install.packages()`.
https://cran.rstudio.com/web/packages/rsconnect/index.html
And it seems the new version of rsconnect have not been uploaded to CRAN
