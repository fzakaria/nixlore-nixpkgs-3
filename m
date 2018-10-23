From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Symlink available commands to bin
Date: Tue, 23 Oct 2018 13:07:31 +0000
Message-ID: <25322.c432238932@nixpkgs.nixlore.dev>
In-Reply-To: <25322@nixpkgs.nixlore.dev>
References: <25322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25322#issuecomment-432238932
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ cat ./foo.awk
#!/usr/bin/env -S awk -f
END { printf "WORKS" }
$ ./foo.awk </dev/null
WORKS
```
