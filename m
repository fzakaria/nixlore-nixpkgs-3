From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Unity3D
Date: Sun, 18 Oct 2015 13:05:11 +0000
Message-ID: <10452.c149012430@nixpkgs.nixlore.dev>
In-Reply-To: <10452@nixpkgs.nixlore.dev>
References: <10452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10452#issuecomment-149012430
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you should ask the question differently, which why do they require to have such permission?
I guess you could try to modify the binary to invert this check in the program, changing a `je` instruction by a `jne`, and then figure out which file it is trying to access by looking at `strace`.
