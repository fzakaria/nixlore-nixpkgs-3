From: "alecuba16" <alecuba16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RStudio fails to build
Date: Wed, 30 Aug 2017 07:19:27 +0000
Message-ID: <25315.c325904879@nixpkgs.nixlore.dev>
In-Reply-To: <25315@nixpkgs.nixlore.dev>
References: <25315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25315#issuecomment-325904879
X-GitHub-Login: alecuba16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same problem here but with rstudio 1.0.153 on gentoo x64 with qtwebkit 5.7.1 and R 3.4.1

`
/var/tmp/portage/sci-mathematics/rstudio-1.0.153/work/rstudio-1.0.153/src/cpp/r/RRoutines.cpp: In function ‘void rstudio::r::routines::registerAll()’:
/var/tmp/portage/sci-mathematics/rstudio-1.0.153/work/rstudio-1.0.153/src/cpp/r/RRoutines.cpp:62:21: error: ‘struct R_CMethodDef’ has no member named ‘styles’; did you mean ‘types’?
       nullMethodDef.styles = NULL;
                     ^~~~~~
`
