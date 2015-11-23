From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdf-tools: init at v0.70
Date: Mon, 23 Nov 2015 14:23:56 +0000
Message-ID: <11220.c158947138@nixpkgs.nixlore.dev>
In-Reply-To: <11220@nixpkgs.nixlore.dev>
References: <11220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11220#issuecomment-158947138
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your help. The error is now

```
installing
Parsing tar file...
Parsing tar file...done
Package `tablist-0.70' is unavailable
builder for ‘/nix/store/llmq1q6ngk9g2w859bqcwzggrvgcl9qz-emacs-pdf-tools-0.70.drv’ failed with exit code 255
error: build of ‘/nix/store/llmq1q6ngk9g2w859bqcwzggrvgcl9qz-emacs-pdf-tools-0.70.drv’ failed
The invocation of "nix-build -A emacs24PackagesNg.pdf-tools /home/travis/.nox/nixpkgs" failed
```

`tablist` is a `.el` file included in the tar. But I don't know why `tablist-0.70` is searched and not found.
