From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Added TEXMF variable to environment for tex wrappers, fixes #19279
Date: Wed, 26 Sep 2018 02:51:28 +0000
Message-ID: <47370.c424567121@nixpkgs.nixlore.dev>
In-Reply-To: <47370@nixpkgs.nixlore.dev>
References: <47370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47370#issuecomment-424567121
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~It seems like there is already all the paths defined in ```share/texmf/web2c/texmf.cnf``` and ```mtxrun``` manages to ignore those. Enabling ```--verbose``` output I get https://pastebin.com/QPjn0hJS , which indicates that it indicates empty ```TEXMFCNF```. I don't mind applying the workaround, but we might want to report this upstream as well.~~
