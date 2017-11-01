From: "fusion809" <fusion809@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runescape-launcher: init at 2.2.4, fixes #30582
Date: Wed, 01 Nov 2017 15:33:38 +0000
Message-ID: <31075.c341142334@nixpkgs.nixlore.dev>
In-Reply-To: <31075@nixpkgs.nixlore.dev>
References: <31075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31075#issuecomment-341142334
X-GitHub-Login: fusion809
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've successfully built it on Arch Linux, but it fails to run, giving the error:
```bash
/nix/store/iwxs4nwk80arwkvqdjqcy74r34wcg3wl-chroot-user:45:in `block in make_fcall': Invalid argument (Errno::EINVAL)
        from /nix/store/iwxs4nwk80arwkvqdjqcy74r34wcg3wl-chroot-user:115:in `<main>'
```
the build gave some collision issues, full log can be found [here](https://gist.github.com/fusion809/34c3a54c3491b5dde968088910c3f9b2).
