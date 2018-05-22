From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: User environment not updating to system binaries/libraries (persistent)
Date: Tue, 22 May 2018 10:28:44 +0000
Message-ID: <39955.c390942247@nixpkgs.nixlore.dev>
In-Reply-To: <39955@nixpkgs.nixlore.dev>
References: <39955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39955#issuecomment-390942247
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Go problems are fixed by deleting `~/.cache/go-build`
Emscripten problems are fixed by deleting `~/.emscripten*`
I wish I knew what was causing this issue, but I'll close for now.
