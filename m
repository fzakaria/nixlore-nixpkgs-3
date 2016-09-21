From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Miscellaneous: Don't use mkEnableOption
Date: Wed, 21 Sep 2016 05:24:48 +0000
Message-ID: <18803.c248514836@nixpkgs.nixlore.dev>
In-Reply-To: <18803@nixpkgs.nixlore.dev>
References: <18803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18803#issuecomment-248514836
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, I've already found a handful of non-obvious mistakes such as

```
enable = mkEnableOption "Whether to run the rspamd daemon.";
```
