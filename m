From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust: bootstrap from source
Date: Sun, 19 Apr 2020 16:54:09 +0000
Message-ID: <85542.c616181586@nixpkgs.nixlore.dev>
In-Reply-To: <85542@nixpkgs.nixlore.dev>
References: <85542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85542#issuecomment-616181586
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mean it is nice in theory that we can bootstrap our own rustc just relying on a C++ compiler, but given that rust has a release every month would this this not result insane long change. Right now these are 14 rust versions. By the end of the year, we would have 22. This makes 5.5h of compiling on "modern" hardware and it just gets worse - I was lately working on better cross-compiling in nixpkgs. Things like this makes it really hard to maintain your own cross-compiling toolchain without a big build cluster. What is the trend with mrustc, are they catching up with rustc or do they fall more behind?
