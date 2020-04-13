From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plasma-workspace: crashed plasmashell gets restarted without wrapper
Date: Mon, 13 Apr 2020 19:44:20 +0000
Message-ID: <80550.c613062603@nixpkgs.nixlore.dev>
In-Reply-To: <80550@nixpkgs.nixlore.dev>
References: <80550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80550#issuecomment-613062603
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can probably repro by deliberately inducing a crash, there should be some ways to do that on linux. (gdb?)
(hmm...or you could just send a signal? https://serverfault.com/questions/823653/how-to-crash-a-single-process-in-linux)
