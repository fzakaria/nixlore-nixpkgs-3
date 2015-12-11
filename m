From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texinfo: fix doCheck properly, cleanup
Date: Fri, 11 Dec 2015 10:24:24 +0000
Message-ID: <11527.c163903032@nixpkgs.nixlore.dev>
In-Reply-To: <11527@nixpkgs.nixlore.dev>
References: <11527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11527#issuecomment-163903032
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat, if we made that change, then we'd lose the dependency on `procps` but nothing else, right?
