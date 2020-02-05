From: "eonpatapon" <eonpatapon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kapow: init at 1.5.10
Date: Wed, 05 Feb 2020 20:53:07 +0000
Message-ID: <78407.c582606859@nixpkgs.nixlore.dev>
In-Reply-To: <78407@nixpkgs.nixlore.dev>
References: <78407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78407#issuecomment-582606859
X-GitHub-Login: eonpatapon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builded it locally, but execution doesn't work for me:

```
/nix/store/sl5r2n3zxv9d0qmx65arh5y9rzv8lrzz-kapow-1.5.9/bin/kapow

(process:13658): GLib-GIO-ERROR **: 21:50:48.873: No GSettings schemas are installed on the system
Trace/breakpoint trap (core dumped)
```

Also you should make two commits, one for the package, one for adding yourself in maintainers.

The commit message for adding the package would be: `kapow: init at 1.5.9`
