From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsb-release: init at 1.4
Date: Sun, 24 Apr 2016 11:46:33 +0000
Message-ID: <14901.c213946443@nixpkgs.nixlore.dev>
In-Reply-To: <14901@nixpkgs.nixlore.dev>
References: <14901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14901#issuecomment-213946443
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After adding `/etc/nixos-release` with this text:

```
NixOS release 16.09.git.56a2384 (Flounder)
```

It reports:

```
 nixpkgs git:(master) ✗ result/bin/lsb_release -a
LSB Version:    n/a
Distributor ID: NixOS
Description:    NixOS release 16.09.git.56a2384 (Flounder)
Release:    16.09.git.56a2384
Codename:   Flounder
```

From what I understand, `/etc/os-release` is a _separate_ standard by Freedesktop.org *sigh*. Also we have `/etc/NIXOS`, empty one.
