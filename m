From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: 1.8.7 -> 1.9.1
Date: Wed, 11 Jan 2017 07:37:55 +0000
Message-ID: <21173.c271799131@nixpkgs.nixlore.dev>
In-Reply-To: <21173@nixpkgs.nixlore.dev>
References: <21173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21173#issuecomment-271799131
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strange, I run `nix-shell` on NixOS 17.03.git.690456d (Gorilla) and got:
```
Installing the 'vagrant-libvirt' plugin. This can take a few minutes...
Fetching: ruby-libvirt-0.7.0.gem (100%)
Building native extensions.  This could take a while...
Fetching: fog-libvirt-0.3.0.gem (100%)
Fetching: vagrant-libvirt-0.0.37.gem (100%)
Installed the plugin 'vagrant-libvirt (0.0.37)'!
```
