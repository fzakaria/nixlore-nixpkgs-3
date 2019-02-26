From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add some more priorities
Date: Tue, 26 Feb 2019 05:28:06 +0000
Message-ID: <56031.c467300540@nixpkgs.nixlore.dev>
In-Reply-To: <56031@nixpkgs.nixlore.dev>
References: <56031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56031#issuecomment-467300540
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried building nixos based on this branch, and it looks like you reduced the collision messages to just 

```
collision between `/nix/store/8gv3nahv1bdhabvc93id7xn4zmljd8nw-systemd-239.20190110/bin/resolvconf' and `/nix/store/y0xm9v30i7anp39cbnjcs4wyxcn7cl6m-openresolv-3.9.0/bin/resolvconf'
collision between `/nix/store/8gv3nahv1bdhabvc93id7xn4zmljd8nw-systemd-239.20190110/sbin/resolvconf' and `/nix/store/y0xm9v30i7anp39cbnjcs4wyxcn7cl6m-openresolv-3.9.0/sbin/resolvconf'
collision between `/nix/store/pg59y28wahizfgjl695jr3wxjnnfj8mj-procps-3.3.15/bin/kill' and `/nix/store/brwmxi4vnd8byrf2mmd0xjxa679ndddm-coreutils-8.30/bin/kill'
collision between `/nix/store/pg59y28wahizfgjl695jr3wxjnnfj8mj-procps-3.3.15/bin/uptime' and `/nix/store/brwmxi4vnd8byrf2mmd0xjxa679ndddm-coreutils-8.30/bin/uptime'
collision between `/nix/store/pg59y28wahizfgjl695jr3wxjnnfj8mj-procps-3.3.15/share/man/man1/kill.1.gz' and `/nix/store/brwmxi4vnd8byrf2mmd0xjxa679ndddm-coreutils-8.30/share/man/man1/kill.1.gz'
collision between `/nix/store/pg59y28wahizfgjl695jr3wxjnnfj8mj-procps-3.3.15/share/man/man1/uptime.1.gz' and `/nix/store/brwmxi4vnd8byrf2mmd0xjxa679ndddm-coreutils-8.30/share/man/man1/uptime.1.gz'
```
