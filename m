From: "jameshfisher" <jameshfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing gnome-terminal fails; could not find gtk-builder-convert
Date: Sun, 09 Feb 2014 13:53:47 +0000
Message-ID: <1718.c34574318@nixpkgs.nixlore.dev>
In-Reply-To: <1718@nixpkgs.nixlore.dev>
References: <1718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1718#issuecomment-34574318
X-GitHub-Login: jameshfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, and if this helps:

```
# nix-channel --list
perl: warning: Setting locale failed.
perl: warning: Please check that your locale settings:
    LANGUAGE = (unset),
    LC_ALL = (unset),
    LANG = "en_UK.UTF-8"
    are supported and installed on your system.
perl: warning: Falling back to the standard locale ("C").
nixos https://nixos.org/channels/nixos-13.10
```

(The locale errors are another thing I need to fix.)
