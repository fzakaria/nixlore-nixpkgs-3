From: "WizardUli" <WizardUli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python's packageOverrides isn't composable
Date: Tue, 30 May 2023 09:46:08 +0000
Message-ID: <44426.c1568129924@nixpkgs.nixlore.dev>
In-Reply-To: <44426@nixpkgs.nixlore.dev>
References: <44426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44426#issuecomment-1568129924
X-GitHub-Login: WizardUli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've had success with this kind of usage:
> 
> ```
>     (python3.withPackages (_: with python3.pkgs; [
>       solidpython2
>     ]))
> ```

That's exactly what I've ended up using.
