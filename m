From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross-Compilation: State of the union for x86_64-linux binaries on darwin
Date: Mon, 09 Apr 2018 01:45:03 +0000
Message-ID: <27934.c379603555@nixpkgs.nixlore.dev>
In-Reply-To: <27934@nixpkgs.nixlore.dev>
References: <27934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27934#issuecomment-379603555
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 Is the "special" substituter inevitable for macOS cross? I'd like to be able to do "true" cross compile stuff on macOS but everything seems to lead to @puffnfresh's Linux VM route. That can probably work but seems a little bit like cheating. Ideally macOS cross compiling should work just like Linux cross compiling does.
