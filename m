From: "aristidb" <aristidb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Starting my NixOS container fails since systemd 217 update
Date: Mon, 24 Nov 2014 19:21:44 +0000
Message-ID: <5116.c64247968@nixpkgs.nixlore.dev>
In-Reply-To: <5116@nixpkgs.nixlore.dev>
References: <5116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5116#issuecomment-64247968
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[pid 26993] writev(2, [{"Failed to create mount point /crypted/containers/irc/nix/var/nix/profiles: File exists", 86}, {"\n", 1}], 2) = 87
```

So it looks like it's the same issue.
