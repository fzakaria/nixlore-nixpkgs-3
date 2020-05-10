From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cmake files shipped with the "fmt" library are broken
Date: Sun, 10 May 2020 12:45:32 +0000
Message-ID: <87473.c626322828@nixpkgs.nixlore.dev>
In-Reply-To: <87473@nixpkgs.nixlore.dev>
References: <87473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87473#issuecomment-626322828
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The file seems to be generated here: https://github.com/fmtlib/fmt/blob/963ee0831049b2e07d2b37e975a4b974a437749f/CMakeLists.txt#L280-L283

Maybe it is a CMake bug? I do not understand CMake enough to be able to tell for sure.
