From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't run second Xorg session: Error compiling keymap (server-1)
Date: Fri, 24 Jun 2016 11:45:40 +0000
Message-ID: <16472.c228325329@nixpkgs.nixlore.dev>
In-Reply-To: <16472@nixpkgs.nixlore.dev>
References: <16472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16472#issuecomment-228325329
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[  1996.742] (EE) intel(0): failed to set mode: Permission denied [13]
```

This line can be traced to a specific `systemd` update.
