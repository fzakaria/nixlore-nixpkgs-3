From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: It takes two separate LLVM builds to build mesa
Date: Mon, 17 Sep 2018 11:50:39 +0000
Message-ID: <46768.c421982765@nixpkgs.nixlore.dev>
In-Reply-To: <46768@nixpkgs.nixlore.dev>
References: <46768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46768#issuecomment-421982765
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah this was indeed a desperately pending task for valgrind 👍 At the time of #23393 `llvm_39` was the only available option for `dsymutil` and afaik the stdenv was on 3.8 or 3.7
