From: "fk29g" <fk29g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] git-remote-s3: init at 0.4.2
Date: Fri, 13 Nov 2026 14:34:36 +0000
Message-ID: <586938.r5892828835@nixpkgs.nixlore.dev>
In-Reply-To: <586938@nixpkgs.nixlore.dev>
References: <586938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586938#pullrequestreview-5892828835
X-GitHub-Login: fk29g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261113143436.MVDr7rQDaZlOQxHKlLfTj7bXQSDbU5wW4pBvS56sk3M@z>

Actually, *final* nitpick (I promise) I didn't notice before:

```nix
description = "Git remote helper to use S3 as a git remote and LFS server.";
```

This should not end with a period according to:
https://nixos.org/manual/nixpkgs/unstable/#var-meta-description
and
https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
