From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Agda rework
Date: Thu, 23 Jan 2020 15:04:17 +0000
Message-ID: <76653.c577720577@nixpkgs.nixlore.dev>
In-Reply-To: <76653@nixpkgs.nixlore.dev>
References: <76653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76653#issuecomment-577720577
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > As far as I can tell, the latex backend works if --with-compiler is set
> 
> I guess this in particular requires the package to mention texlive, so this seems like a good solution.

Perhaps I am wrong, but it seems to me that the latex backend does not rely on texlive, and that it only generates the .tex file. I do have texlive in my environment though so maybe it is using that without me knowing
