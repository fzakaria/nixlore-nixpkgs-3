From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gimp failed to build on macOS High Sierra
Date: Fri, 25 May 2018 08:07:05 +0000
Message-ID: <41071.c391975764@nixpkgs.nixlore.dev>
In-Reply-To: <41071@nixpkgs.nixlore.dev>
References: <41071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41071#issuecomment-391975764
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird the code works just fine on Linux, Maybe `glib-networking` does not compile with TLS, relying on platform libraries, though the darwin package seems to have the same set of modules as the linux one. Maybe try `strace ./a.out`.
