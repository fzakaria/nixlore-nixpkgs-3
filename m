From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git has an undeclared runtime dependency on ssh
Date: Fri, 01 Apr 2022 19:43:35 +0000
Message-ID: <1923.c1086263741@nixpkgs.nixlore.dev>
In-Reply-To: <1923@nixpkgs.nixlore.dev>
References: <1923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1923#issuecomment-1086263741
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure if we should really hard-code a SSH binary or if we should e.g. just reference a SSH binary as a fallback.

FYI: https://github.com/NixOS/nixpkgs/pull/166334 is about to revert this and I currently believe that this is a good idea.
