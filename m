From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot run phantomjs
Date: Tue, 31 May 2016 11:00:13 +0000
Message-ID: <15719.c222656756@nixpkgs.nixlore.dev>
In-Reply-To: <15719@nixpkgs.nixlore.dev>
References: <15719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15719#issuecomment-222656756
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce:
``` shellCommands
$ nix-env -f '<nixpkgs>' -iA phantomjs2
installing ‘phantomjs-2.1.1’

$ cat /tmp/hello.js 
console.log('Hello, world!');
phantom.exit();

$ phantomjs /tmp/hello.js 
Hello, world!
```
I'm running nixos version 6d16979
