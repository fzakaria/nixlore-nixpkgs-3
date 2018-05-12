From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages: fix binutils path on Darwin
Date: Sat, 12 May 2018 00:21:34 +0000
Message-ID: <40360.c388515810@nixpkgs.nixlore.dev>
In-Reply-To: <40360@nixpkgs.nixlore.dev>
References: <40360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40360#issuecomment-388515810
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

binutils is GNU binutils, darwin.cctools is Apple's linker, darwin.binutils is a mashup of the two so linking is correct but other GNU binutils are also present.
