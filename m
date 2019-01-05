From: "bkase" <bkase@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dconf-0.30.1.drv fails to build with linker error on macOS
Date: Sat, 05 Jan 2019 06:00:30 +0000
Message-ID: <53307.c451630880@nixpkgs.nixlore.dev>
In-Reply-To: <53307@nixpkgs.nixlore.dev>
References: <53307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53307#issuecomment-451630880
X-GitHub-Login: bkase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

using clang, it built. Here is my output:

```
▿
𝝺 env G_MESSAGES_DEBUG=all /nix/store/vwvcw20323864pir35g11f74qnn0x13y-schema-test/test 
GLib-GIO-Message: 22:00:01.269: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
Theme: Adwaita
```
