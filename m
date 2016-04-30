From: "svend" <svend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinentry-mac: init at 0.9.4
Date: Sat, 30 Apr 2016 14:50:19 +0000
Message-ID: <12255.c215971220@nixpkgs.nixlore.dev>
In-Reply-To: <12255@nixpkgs.nixlore.dev>
References: <12255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12255#issuecomment-215971220
X-GitHub-Login: svend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kirelagin I am using it by specifying the full path to the binary in `~/.gnupg/gpg-agent.conf` like this:

```
pinentry-program /Users/username/.nix-profile/Applications/pinentry-mac.app/Contents/MacOS/pinentry-mac
```

If anyone knows how to get gnupg to use pinenty-mac as the default pinentry, please let me know.
