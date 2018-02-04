From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [emacs] No longer able to use melpaUnstable from nixos-unstable in a stable Emacs
Date: Sun, 04 Feb 2018 17:55:16 +0000
Message-ID: <33777.c362925733@nixpkgs.nixlore.dev>
In-Reply-To: <33777@nixpkgs.nixlore.dev>
References: <33777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33777#issuecomment-362925733
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mattbillenstein, no, this still happens with Emacs from the newest 17.09.2905 c1d9aff56e0 and MELPA Unstable from the newest nixos-unstable 2e4aded366914d625a2f31208e8ac8548cb43a7e:

```
building path(s) ‘/nix/store/1nj6lchp5wjhsv4y9kda07h67sxncf18-emacs-packages-deps’
/nix/store/2l3kdnzvavyzdzyr3pz5spsqkrxi92lk-emacs-ensime-20171217.1730/nix-support/setup-hook: line 10: addEnvHooks: command not found
builder for ‘/nix/store/v42za5qxfjd1w11m44hjawarjiryg9sa-emacs-packages-deps.drv’ failed with exit code 127
cannot build derivation ‘/nix/store/7a6mfk6za3iwn6r307bqq80m6spl2n91-emacs-with-packages-25.3.drv’: 1 dependencies couldn't be built
```
