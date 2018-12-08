From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: fix cross-compilation
Date: Sat, 08 Dec 2018 19:24:57 +0000
Message-ID: <51226.c445483550@nixpkgs.nixlore.dev>
In-Reply-To: <51226@nixpkgs.nixlore.dev>
References: <51226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51226#issuecomment-445483550
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is one test case failing on older llvm versions: https://gist.github.com/Mic92/df4ae94fdb5071cfbe660b1c753e9b20

If someone is interested in fixing this, have a look at my old branch: https://github.com/Mic92/nixpkgs/tree/llvm-cross-targets-all
