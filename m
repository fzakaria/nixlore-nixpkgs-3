From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LLVM 3.8 fails to build on OS X 10.11
Date: Thu, 05 May 2016 22:58:16 +0000
Message-ID: <14542.c217304060@nixpkgs.nixlore.dev>
In-Reply-To: <14542@nixpkgs.nixlore.dev>
References: <14542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14542#issuecomment-217304060
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

llvm-38 installs, but does not depend on libcxx-3.8 (except apparently on darwin)
