From: "benpye" <benpye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unifi frequently gives errors on `nixos-rebuild switch`
Date: Tue, 09 Mar 2021 09:16:17 +0000
Message-ID: <61424.c793598943@nixpkgs.nixlore.dev>
In-Reply-To: <61424@nixpkgs.nixlore.dev>
References: <61424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61424#issuecomment-793598943
X-GitHub-Login: benpye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately I still see the following:

```
reloading the following units: var-lib-unifi-dl.mount, var-lib-unifi-lib.mount
var-lib-unifi-dl.mount is not active, cannot reload.
var-lib-unifi-lib.mount is not active, cannot reload.
starting the following units: unifi.service
```

If I attempt to deploy again it does complete successfully however it would be great to resolve the issue properly.
