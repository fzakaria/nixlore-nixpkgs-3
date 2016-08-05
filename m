From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium won't start under a grsecurity kernel
Date: Fri, 05 Aug 2016 20:00:04 +0000
Message-ID: <17460.c237948306@nixpkgs.nixlore.dev>
In-Reply-To: <17460@nixpkgs.nixlore.dev>
References: <17460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17460#issuecomment-237948306
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Continuing conversation from https://github.com/NixOS/nixpkgs/commit/d6528a1b7fad8bdcd5f9ff8cc11565e6c4a1747a#commitcomment-18543799)

This still doesn't work for me :-(

I copy the sandbox binary out of the nix store, `chown 0.0, chmod u+s` and `export CHROME_DEVEL_SANDBOX=$PWD/chrome-sandbox` and invoke the `/nix/store/6h7p0j2c4ammzy4c4jphk8a2brhdkryi-chromium-52.0.2743.116/libexec/chromium/chromium` and `chrome://sandbox` still doesn't report the SUID Sandbox as Yes :-(

Running out of ideas…
