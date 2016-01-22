From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packer: 0.7.5 -> 0.8.6
Date: Fri, 22 Jan 2016 12:09:07 +0000
Message-ID: <12533.c173901130@nixpkgs.nixlore.dev>
In-Reply-To: <12533@nixpkgs.nixlore.dev>
References: <12533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12533#issuecomment-173901130
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll try to use `godep` more in 2 cases:

```
if there's ``Godeps.json``:
    convert it do ``default.nix``
else:
    use ``godep`` to generate ``Godeps.json``
    convert it do ``default.nix``
```

But I don't know when I'll find some time for it :(
