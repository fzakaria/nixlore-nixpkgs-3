From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: "Halo: The Master Chief Collection" fails to run on Proton
Date: Sat, 18 Apr 2020 21:24:24 +0000
Message-ID: <76516.c615952017@nixpkgs.nixlore.dev>
In-Reply-To: <76516@nixpkgs.nixlore.dev>
References: <76516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76516#issuecomment-615952017
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because this option isolates what libraries steam uses. (Only the system specified ones and not the ones shipped with steam)

Though, now that I think of it a good start might be to add all the libraries that normally ship with steam to the previous expression.
