From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd cannot find `systemd-ask-password` executable
Date: Mon, 04 Mar 2013 10:45:23 +0000
Message-ID: <353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I saw the following error message on my NixOS machine a minute ago:

```
# mount -t cifs //bfnfs02/MapDataDelivery /mnt/MapDataDelivery -o user=foo,uid=1000
sh: /bin/systemd-ask-password: No such file or directory
```

That seems to me like systemd is looking for the `systemd-ask-password` in the wrong place?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/353
