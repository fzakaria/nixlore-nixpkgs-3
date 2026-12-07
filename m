From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wine64: build with LLVM from Nixpkgs instead of a binary distribution
Date: Mon, 07 Dec 2026 12:01:23 +0000
Message-ID: <598316.c7481358115@nixpkgs.nixlore.dev>
In-Reply-To: <598316@nixpkgs.nixlore.dev>
References: <598316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598316#issuecomment-7481358115
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207120123.aAA4EHOKkjwSJhNJqpbPKimdat2x1_9vegjpRXdXfGc@z>

Latest push fixes https://github.com/NixOS/nixpkgs/pull/598316#discussion_r4817382820, makes llvm-mingw private to Wine, and also builds x86_64-linux with it instead of GCC.
