From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flexibee: 2019.3.0.3 -> 2019.3.0.7 and adding the server binary
Date: Sun, 03 Nov 2019 11:10:54 +0000
Message-ID: <72428.c549126082@nixpkgs.nixlore.dev>
In-Reply-To: <72428@nixpkgs.nixlore.dev>
References: <72428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72428#issuecomment-549126082
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running `flexibee-server` ends up with error:

```
$ flexibee-server 
mkfifo: cannot create fifo '/run/flexibee-17229.pipe': Permission denied
/nix/store/wfcdnsbxzfs81ir53gvq5jb909xz1pla-flexibee-2019.3.0.7/bin/.flexibee-server-wrapped: line 274: /var/log/flexibee.log: Permission denied
cat: /run/flexibee-17229.pipe: No such file or directory
```
