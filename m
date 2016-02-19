From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Idea: option to make pure wrappers
Date: Fri, 19 Feb 2016 22:14:40 +0000
Message-ID: <13130.c186431323@nixpkgs.nixlore.dev>
In-Reply-To: <13130@nixpkgs.nixlore.dev>
References: <13130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13130#issuecomment-186431323
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe I got a bit carried away :)

Do you agree that as a packager it's easy to miss run-time dependencies and that it would be nice if most programs didn't look outside of their derivation path ? Obviously it doesn't work for all programs.

Is it crazy to wrap all executables in an environment-stripping script ?
