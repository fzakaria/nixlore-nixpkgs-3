From: "nomosyn" <nomosyn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin: aspell doesn't work
Date: Tue, 14 Oct 2014 14:29:44 +0000
Message-ID: <4521.c59053874@nixpkgs.nixlore.dev>
In-Reply-To: <4521@nixpkgs.nixlore.dev>
References: <4521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4521#issuecomment-59053874
X-GitHub-Login: nomosyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well... I'm fairly new to `nix`, i.e. I don't know what I'm doing yet...
For what I understood from the doc I read is that "stuff" should work for osx...
But here I cannot find the dictionnaries : 

```
ispell-init-process: Error: The file "/nix/store/r49lfggg2nl4qnjl5w7knlihik1qxjz9-aspell-0.60.6.1/lib/aspell/english" can not be opened for reading.
```

And this command:

```
$ ls /nix/store/r49lfggg2nl4qnjl5w7knlihik1qxjz9-aspell-0.60.6.1/lib/aspell | grep -i english
```

Does not yield anything as expected from the error...

So, what's to be done ? Modify the way `nix-env -i aspell-dict-en-7.1-0` is processed ?

We may use nix to deploy, so I'm very curious to know what are the resources to look at to solve this kind of issues.
