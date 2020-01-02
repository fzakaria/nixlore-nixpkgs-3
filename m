From: "BrianHicks" <BrianHicks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.ormolu is broken
Date: Thu, 02 Jan 2020 12:12:09 +0000
Message-ID: <76638.c570190693@nixpkgs.nixlore.dev>
In-Reply-To: <76638@nixpkgs.nixlore.dev>
References: <76638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76638#issuecomment-570190693
X-GitHub-Login: BrianHicks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks! I tried it, and it appears that Ormolu does indeed need the mentioned version of `ghc-lib-parser` (need 8.8.1, have 8.8.0.) I see you asked in that thread for how to update versions—did you ever get an answer? I can try that next.
