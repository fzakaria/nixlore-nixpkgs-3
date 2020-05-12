From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unrpa: init at 2.3.0
Date: Tue, 12 May 2020 19:59:10 +0000
Message-ID: <87677.c627560971@nixpkgs.nixlore.dev>
In-Reply-To: <87677@nixpkgs.nixlore.dev>
References: <87677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87677#issuecomment-627560971
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reading about the package, it seems that we are more interested in the executable, rather than being able to import it as a library. So we should be using `buildPythonApplication`, please read https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonapplication-function for more details on packaging python applications with nix :)
