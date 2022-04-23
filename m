From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Biber and BibLatex incompatibility
Date: Sat, 23 Apr 2022 16:24:28 +0000
Message-ID: <88067.c1107529740@nixpkgs.nixlore.dev>
In-Reply-To: <88067@nixpkgs.nixlore.dev>
References: <88067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88067#issuecomment-1107529740
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nerosnm Which version of nixpkgs are you using?
What is the output of:
```
biber --version
realpath `which latex`
```
