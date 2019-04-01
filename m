From: "tex" <tex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MinGW-W64 cross-compilation bug roundup
Date: Mon, 01 Apr 2019 12:16:38 +0000
Message-ID: <24984.c478555234@nixpkgs.nixlore.dev>
In-Reply-To: <24984@nixpkgs.nixlore.dev>
References: <24984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24984#issuecomment-478555234
X-GitHub-Login: tex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I am trying to cross compile my package which uses std c++11 features like std::mutex which seems to be supported with mingw w64 with posix threading model.
With current master nixpkgs cross compilation fails on `error: 'mutex' in namespace 'std' does not name a type`...

Any idea what needs to be done to get mingw w64 with posix threading model with nixpkgs?
