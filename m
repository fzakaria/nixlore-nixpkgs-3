From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: setting root's shell throws an error
Date: Wed, 20 Aug 2014 07:55:55 +0000
Message-ID: <3688.c52744827@nixpkgs.nixlore.dev>
In-Reply-To: <3688@nixpkgs.nixlore.dev>
References: <3688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3688#issuecomment-52744827
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try

```
users.extraUsers.root.shell = mkForce "/bin/sh" ;
```
