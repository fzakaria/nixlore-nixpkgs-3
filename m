From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Albert help request]: open file with nautilus instead of chrome
Date: Sat, 06 May 2017 15:04:25 +0000
Message-ID: <25556.c299645630@nixpkgs.nixlore.dev>
In-Reply-To: <25556@nixpkgs.nixlore.dev>
References: <25556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25556#issuecomment-299645630
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does:

```
$ xdg-mime default nautilus.desktop inode/directory
```

help with the folders issue? If needed you can revert this by removing the entry from .`~/.local/share/applications/mimeapps.list` and / or `~/.config/mimeapps.list`.
Unsure if there is a more general / better solution of managing file associations.
