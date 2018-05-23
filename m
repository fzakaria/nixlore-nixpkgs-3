From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] llvm: factor out compiler-rt, fix libstdcxxStdenv sanitizer headers
Date: Wed, 23 May 2018 17:38:38 +0000
Message-ID: <39743.c391435455@nixpkgs.nixlore.dev>
In-Reply-To: <39743@nixpkgs.nixlore.dev>
References: <39743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39743#issuecomment-391435455
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Contrary to my initial reaction, `depsTargetTarget` does, in fact, seem to be adequate for compiler-rt!
