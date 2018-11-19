From: "exarkun" <exarkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nspr doesn't cross compile
Date: Mon, 19 Nov 2018 02:01:02 +0000
Message-ID: <50656.c439749646@nixpkgs.nixlore.dev>
In-Reply-To: <50656@nixpkgs.nixlore.dev>
References: <50656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50656#issuecomment-439749646
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks.  As far as I can tell, this hasn't helped the issue.  The build fails the same way:

```
/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash: ../../../config/./nsinstall: cannot execute binary file: Exec format error
```

Though the configure flags have apparently been changed:

```
configure flags: ... --build=x86_64-unknown-linux-gnu --host=armv7l-unknown-linux-gnueabihf
```
