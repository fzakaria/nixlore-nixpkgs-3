From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Integrated terminal running zsh crash Visual Studio Code
Date: Tue, 23 Jul 2019 14:39:59 +0000
Message-ID: <65261.c514239701@nixpkgs.nixlore.dev>
In-Reply-To: <65261@nixpkgs.nixlore.dev>
References: <65261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65261#issuecomment-514239701
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-store --realize /nix/store/5l5hrigqi363qdyi71wf13qwcm0iamg1-zsh-5.7.1
$ SHELL=/nix/store/5l5hrigqi363qdyi71wf13qwcm0iamg1-zsh-5.7.1/bin/zsh code
```
then inside of vscode:
```
x1% echo $SHELL
/nix/store/5l5hrigqi363qdyi71wf13qwcm0iamg1-zsh-5.7.1/bin/zsh
```

Did you try and remove your .zsh config yet?
