From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Getting more developers to contribute to Nixpkgs documentation
Date: Fri, 14 Oct 2016 12:18:49 +0000
Message-ID: <1960.c253784398@nixpkgs.nixlore.dev>
In-Reply-To: <1960@nixpkgs.nixlore.dev>
References: <1960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1960#issuecomment-253784398
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a big fan of Asciidoc (with the Asciidoctor toolchain), which is markdown-like but doesn't suffer from variant explosion, has well defined extension points, and was created with Docbook in mind, meaning it has really good Docbook compatibility and the toolchain can do conversions out of the box. This makes it easy to use in parallel with Docbook, but it also has easy outputters for HTML, PDF, man pages and more.
