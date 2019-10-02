From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bazel fails to build java-tutorial project
Date: Wed, 02 Oct 2019 04:16:57 +0000
Message-ID: <70219.c537327616@nixpkgs.nixlore.dev>
In-Reply-To: <70219@nixpkgs.nixlore.dev>
References: <70219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70219#issuecomment-537327616
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's how I've been using it as well. I think it's ok for it to be that way: for it to work out of the box for any particular build would require adding too many dependencies, and making it work out of the box only for java would make it more confusing when you want to use it for other languages. For example if you were to try to build python and it would fail because you didn't add the python derivation to your shell you'd be left wondering which dependencies you need to add and which are already included with it.
