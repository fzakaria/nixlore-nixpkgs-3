From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd.nspawn: fix missing suffix
Date: Tue, 04 Jul 2017 14:28:55 +0000
Message-ID: <27117.c312891915@nixpkgs.nixlore.dev>
In-Reply-To: <27117@nixpkgs.nixlore.dev>
References: <27117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27117#issuecomment-312891915
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strange. I have an nspawn container and the extension is added:

```
$ cd /etc/systemd/nspawn
$ ls -la foo.nspawn
lrwxrwxrwx 1 root root 70 Jan  1  1970 foo.nspawn -> /nix/store/dxx5f1bd4gvkc5d3rmkc32v9xnfyp4x5-unit-foo.nspawn/foo.nspawn
```

what does it look like on your machine?
