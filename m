From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Executables built by GHC 7.8.2 need to have DYLD_LIBRARY_PATH set in a wrapper
Date: Sat, 24 May 2014 19:52:01 +0000
Message-ID: <2488.c44098109@nixpkgs.nixlore.dev>
In-Reply-To: <2488@nixpkgs.nixlore.dev>
References: <2488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2488#issuecomment-44098109
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am sorry, but I cannot help much remedying this issue. I don't know much about Darwin, and I don't have access to that platform either. All I can do is disable shared library support on Darwin by default in the Cabal builder?
