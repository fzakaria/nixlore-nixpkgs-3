From: "Rotsor" <Rotsor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Updated Mesa to 9.0.2
Date: Mon, 28 Jan 2013 19:12:37 +0000
Message-ID: <277.c12798507@nixpkgs.nixlore.dev>
In-Reply-To: <277@nixpkgs.nixlore.dev>
References: <277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277#issuecomment-12798507
X-GitHub-Login: Rotsor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti, unfortunately I wasn't able to make r600-llvm-compiler work. Its build failed for some reason or two, one of them being incompatible CXX flags between LLVM and Mesa (LLVM disables RTTI while Mesa doesn't).
