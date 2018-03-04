From: "oparkins" <oparkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dropbox-cli refuses to sync
Date: Sun, 04 Mar 2018 17:58:43 +0000
Message-ID: <35303.c370249301@nixpkgs.nixlore.dev>
In-Reply-To: <35303@nixpkgs.nixlore.dev>
References: <35303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35303#issuecomment-370249301
X-GitHub-Login: oparkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am also having the same problem. 

```
$> dropbox status
Up to date
```

But my dropbox folder located on my computer is empty. When I add a file named nixos, it will only report:
```
$> dropbox status
Syncing "nixos"
Uploading "nixos"...
```

I have also deleted `~/.dropbox*` and `~/Dropbox`. After restarting Dropbox, the problem does not  go away.
