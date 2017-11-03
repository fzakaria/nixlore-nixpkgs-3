From: "TerkiKerel" <TerkiKerel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tor browser update fails
Date: Fri, 03 Nov 2017 14:26:53 +0000
Message-ID: <31190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31190
X-GitHub-Login: TerkiKerel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

Tor browser can not update. I get this error:

curl: (35) OpenSSL SSL_connect: SSL_ERROR_SYSCALL in connection to dist.torproject.org:443 
error: cannot download tor-browser-linux64-7.0.8_en-US.tar.xz from any mirror
builder for ‘/nix/store/pglrsqd9qvvv6ngxa27n5q0294wq7mac-tor-browser-linux64-7.0.8_en-US.tar.xz.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/4bl780jff14nvm4walsiyrv8jr697asa-tor-browser-bundle-bin-7.0.8.drv’: 1 dependencies couldn't be built

I live in turkey. I think they blocked something again...

Thank you

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31190
