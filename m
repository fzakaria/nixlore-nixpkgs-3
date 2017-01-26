From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dropbox crashes on first run
Date: Thu, 26 Jan 2017 00:11:10 +0000
Message-ID: <21148.c275273193@nixpkgs.nixlore.dev>
In-Reply-To: <21148@nixpkgs.nixlore.dev>
References: <21148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21148#issuecomment-275273193
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can reproduce:
 * NixOS `17.03pre98682.f673243 (Gorilla)`
 * built using nixpkgs `27ec407f4de6ad437cfada5b999bb68dbea28150`

@ttuegel Here's the log with `strace`: [log.txt](https://github.com/NixOS/nixpkgs/files/731251/log.txt)

Here's the same log as a gist: https://gist.github.com/siddharthist/27e54f892aba21363da471162b529e7a
