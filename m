From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Print old + new UID/GID when "warning: not applying GID change of group xyz"
Date: Wed, 12 Aug 2015 13:35:43 +0000
Message-ID: <9217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9217
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would be helpful to print the old and new UID / GID numbers in the messages printed at nixos-rebuild time, as seen here:

```
$ sudo nixos-rebuild switch
...
warning: not applying GID change of group ‘munin’
warning: not applying UID change of user ‘munin’
warning: not applying UID change of user ‘ntp’
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9217
