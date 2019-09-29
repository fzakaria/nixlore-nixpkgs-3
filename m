From: "rummik" <rummik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mailspring: init at 1.6.3
Date: Sun, 29 Sep 2019 22:58:08 +0000
Message-ID: <69384.c536349942@nixpkgs.nixlore.dev>
In-Reply-To: <69384@nixpkgs.nixlore.dev>
References: <69384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69384#issuecomment-536349942
X-GitHub-Login: rummik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tyrion Seems the updated openssl versions didn't include `libcrypto.so.1.0.0`, so a symlink was needed.  It still requires gnome-keyring to function though, or some other keyring with libsecret support
