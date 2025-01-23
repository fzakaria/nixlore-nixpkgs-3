From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: run tests in separate derivation
Date: Thu, 23 Jan 2025 12:12:10 +0000
Message-ID: <26400.c2609653867@nixpkgs.nixlore.dev>
In-Reply-To: <26400@nixpkgs.nixlore.dev>
References: <26400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26400#issuecomment-2609653867
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, @yajo, if I am understanding your proposal correctly, I think that I've outlined a slightly more complicated version of what you are proposing (with a separate build step and with potentially slightly better parallel build/test support) in [this comment](https://github.com/NixOS/nixpkgs/issues/272178#issuecomment-2575845951).
