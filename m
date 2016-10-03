From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python distutils does not use C++ compiler on darwin
Date: Mon, 03 Oct 2016 22:26:24 +0000
Message-ID: <18729.c251245408@nixpkgs.nixlore.dev>
In-Reply-To: <18729@nixpkgs.nixlore.dev>
References: <18729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18729#issuecomment-251245408
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@knedlsepp You are essentially making so that C compiler sees C++ include path, but, in general, nothing guarantees that C compiler will be able to parse C++.
