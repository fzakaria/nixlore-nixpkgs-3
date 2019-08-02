From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchFromGitLab does not know how to unpack source
Date: Fri, 02 Aug 2019 22:13:37 +0000
Message-ID: <65796.c517859005@nixpkgs.nixlore.dev>
In-Reply-To: <65796@nixpkgs.nixlore.dev>
References: <65796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65796#issuecomment-517859005
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That did indeed work. Is it a good idea to use this workaround in a package? If url quoting gets implemented one day, that piece might get double quoted (I could go with `fetchgit` instead).
