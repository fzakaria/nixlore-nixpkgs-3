From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add userdb support to PAM
Date: Mon, 16 Apr 2018 13:01:15 +0000
Message-ID: <39006.c381591030@nixpkgs.nixlore.dev>
In-Reply-To: <39006@nixpkgs.nixlore.dev>
References: <39006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39006#issuecomment-381591030
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39006&attempt_id=5eaa174a-aa89-4808-8850-82bffaddbb54)

Attempted: db, pam

Partial log (click to expand)
```
strip is /nix/store/hbn8i7224ahsrrm6zas7vik7sl0lqjn6-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/krabymxdb4ya6ncg3821g90mldjw69fw-linux-pam-1.3.0-doc
checking for references to /build in /nix/store/krabymxdb4ya6ncg3821g90mldjw69fw-linux-pam-1.3.0-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/cv2h2vkdry3igq28kk886vmzzamgzjvn-linux-pam-1.3.0-man
gzipping man pages under /nix/store/cv2h2vkdry3igq28kk886vmzzamgzjvn-linux-pam-1.3.0-man/share/man/
strip is /nix/store/hbn8i7224ahsrrm6zas7vik7sl0lqjn6-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/cv2h2vkdry3igq28kk886vmzzamgzjvn-linux-pam-1.3.0-man
checking for references to /build in /nix/store/cv2h2vkdry3igq28kk886vmzzamgzjvn-linux-pam-1.3.0-man...
/nix/store/xqq0qfsmn7b2xnfrp93bb4z0y45mlksb-db-5.3.28
/nix/store/vz2s8z8allaka66qwxfdqhrbjqmadfqg-linux-pam-1.3.0
```
