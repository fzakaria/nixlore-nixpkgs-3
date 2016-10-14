From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Getting more developers to contribute to Nixpkgs documentation
Date: Fri, 14 Oct 2016 12:21:34 +0000
Message-ID: <1960.c253784916@nixpkgs.nixlore.dev>
In-Reply-To: <1960@nixpkgs.nixlore.dev>
References: <1960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1960#issuecomment-253784916
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, the Linux kernel originally was leaning towards switching to Asciidoctor, but moved to rst/Sphinx later on due to concerns about adding Ruby code (Asciidoctor) to their build toolchain. IMO, in our case Asciidoctor is a lighter-weight dependency than Pandoc in Haskell which we're already using.
