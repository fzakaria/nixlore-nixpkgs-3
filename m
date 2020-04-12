From: "jiridanek" <jiridanek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CMake is unable to `find_package(Ruby)` because of unusual `with-soname` in ruby package
Date: Sun, 12 Apr 2020 16:32:11 +0000
Message-ID: <85001.c612642108@nixpkgs.nixlore.dev>
In-Reply-To: <85001@nixpkgs.nixlore.dev>
References: <85001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85001#issuecomment-612642108
X-GitHub-Login: jiridanek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```RUBY_LIBRARY: /nix/store/9zbif4pzi5qkdhh8sqn87w11jvw95r42-ruby-2.6.6/bin/ruby```

This looks wrong. It should find the .so file there, not the interpreter binary.
