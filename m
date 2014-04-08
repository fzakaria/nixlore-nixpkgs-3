From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Elm doesn't build on master branch
Date: Tue, 08 Apr 2014 10:19:27 +0000
Message-ID: <2089.c39832101@nixpkgs.nixlore.dev>
In-Reply-To: <2089@nixpkgs.nixlore.dev>
References: <2089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2089#issuecomment-39832101
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know how to fix that issue. Elm requires a version of `binary` that's newer than the one provided by GHC 7.6.3. I'll commit something in a minute ...
