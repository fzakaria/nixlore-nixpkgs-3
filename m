From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leptonica: 1.74.1 -> 1.78.0
Date: Thu, 09 May 2019 23:48:02 +0000
Message-ID: <60392.c491105683@nixpkgs.nixlore.dev>
In-Reply-To: <60392@nixpkgs.nixlore.dev>
References: <60392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60392#issuecomment-491105683
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I note in the backport PR, if you supply `checkInputs = [ gnuplot ]` for this, you can safely enable the tests. I think it just wants gnuplot so it can graph some test results, but I suspect if someone really wanted to get rid of the silly dependency they could supply a completely mock `gnuplot` executable.
