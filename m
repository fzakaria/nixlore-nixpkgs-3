From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] autoPatchelfHook: do not patch statically linked files
Date: Sun, 23 Sep 2018 18:36:31 +0000
Message-ID: <47222.c423837513@nixpkgs.nixlore.dev>
In-Reply-To: <47222@nixpkgs.nixlore.dev>
References: <47222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47222#issuecomment-423837513
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

patchelf does not work on windows/macOS so `isExecutable` only needs to work on elf-based operating systems.
