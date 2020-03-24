From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quartus: expose CLI executables + increase device support
Date: Tue, 24 Mar 2020 19:11:36 +0000
Message-ID: <83234.c603452297@nixpkgs.nixlore.dev>
In-Reply-To: <83234@nixpkgs.nixlore.dev>
References: <83234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83234#issuecomment-603452297
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> should be ${quartus}/modelsim_ase instead of ${quartus}/quartus/sopc_builder.

That is correct :grimacing: I've edited the comment almost right after I've sent it hoping you won't notice.

> Is the -a $1 in exec $@ necessary? Since the first item of $@ is passed as the command name anyway? In the change you proposed to buildFHSUserEnv it makes sense (since it's -a $0) but for -a $1 I think it's redundant.

You were right, that was a mistake.
