From: "sungreen" <sungreen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RStudio fails to build
Date: Sat, 14 Oct 2017 08:36:06 +0000
Message-ID: <25315.c336620314@nixpkgs.nixlore.dev>
In-Reply-To: <25315@nixpkgs.nixlore.dev>
References: <25315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25315#issuecomment-336620314
X-GitHub-Login: sungreen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> /var/tmp/portage/sci-mathematics/rstudio-1.0.153/work/rstudio-1.0.153/src/cpp/r/RRoutines.cpp: In function ‘void rstudio::r::routines::registerAll()’: /var/tmp/portage/sci-mathematics/rstudio-1.0.153/work/rstudio-1.0.153/src/cpp/r/RRoutines.cpp:62:21: error: ‘struct R_CMethodDef’ has no member named ‘styles’; did you mean ‘types’? nullMethodDef.styles = NULL; ^~~~~~

I have the same problem rstudio-1.0.153 on gentoo
