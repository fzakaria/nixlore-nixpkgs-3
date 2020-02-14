From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash-my-aws: add runtime dependencies
Date: Fri, 14 Feb 2020 15:58:59 +0000
Message-ID: <79752.c586350073@nixpkgs.nixlore.dev>
In-Reply-To: <79752@nixpkgs.nixlore.dev>
References: <79752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79752#issuecomment-586350073
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes.  I don't know this particular case, but wrapping executables to extend `$PATH` sounds good.  Typically `wrapProgram` is used to do that.  (You might not even need such tools `*Inputs` after that, but it shouldn't matter.)
