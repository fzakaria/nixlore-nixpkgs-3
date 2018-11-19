From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nspr doesn't cross compile
Date: Mon, 19 Nov 2018 02:58:20 +0000
Message-ID: <50656.c439757408@nixpkgs.nixlore.dev>
In-Reply-To: <50656@nixpkgs.nixlore.dev>
References: <50656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50656#issuecomment-439757408
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Though the configure flags have apparently been changed:

Though I'm not seeing `--target` which my patch adds which seems a bit odd, and `--host` looks the same as in the OP which also shouldn't be the case... and `--build` shouldn't be there any more... Sorry to ask but just to double check - did you actually apply the patch?
