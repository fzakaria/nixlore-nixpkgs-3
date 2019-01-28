From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TeXLive pygmentex package has a Python 2 script that does not work
Date: Mon, 28 Jan 2019 11:27:33 +0000
Message-ID: <10885.c458093913@nixpkgs.nixlore.dev>
In-Reply-To: <10885@nixpkgs.nixlore.dev>
References: <10885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10885#issuecomment-458093913
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@schmittlauch I have in `environment.systemPackages` **both** `pkgs.texlive.combine` with `pygmentex` (which provides the style file `pygmentex.sty` and a non-functional `pygmentex` Python script, because of missing Python dependencies) and `pkgs.pygmentex` (which provides the `pygmentex.py` script). This setup works for me.
