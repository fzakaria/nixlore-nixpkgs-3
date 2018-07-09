From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: warning: Nix search path entry '$HOME/.nix-defexpr/channels' does not exist, ignoring
Date: Mon, 09 Jul 2018 21:40:49 +0000
Message-ID: <40165.c403629394@nixpkgs.nixlore.dev>
In-Reply-To: <40165@nixpkgs.nixlore.dev>
References: <40165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40165#issuecomment-403629394
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cumber 
I also have no channels.
When I run ``nix-channel --update`` as a user, I get:
```
unpacking channels...
created 0 symlinks in user environment
```

When I run it as root,I get:
```
unpacking channels...
warning: Nix search path entry '$HOME/.nix-defexpr/channels' does not exist, ignoring
```

The warning remains, also at the next rebuild.
