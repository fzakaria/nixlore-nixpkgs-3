From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: newgrp in nix-shell gives "setgid: Operation not permitted"
Date: Wed, 31 May 2017 04:41:02 +0000
Message-ID: <20262.c305080997@nixpkgs.nixlore.dev>
In-Reply-To: <20262@nixpkgs.nixlore.dev>
References: <20262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20262#issuecomment-305080997
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat That still doesn't work because it this error:

```
The value for the SHELL variable was not found the /etc/shells file

This incident has been reported
```

Is there some sort of change to /etc/shells needed inside a nix-shell?
