From: "comonoid" <comonoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Some certificate servers in chromium became untrusted
Date: Sun, 10 Jan 2016 13:14:13 +0000
Message-ID: <12298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12298
X-GitHub-Login: comonoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After the last --upgrade, on some sites with HTTPS (including google, google mail, youtube and many others), chromium says

SSL connection error
ERR_SSL_PROTOCOL_ERROR
Hide details
Unable to make a secure connection to the server. This may be a problem with the server, or it may be requiring a client authentication certificate that you don't have.

As i can see in "HTTP/SSL Manage certificates" settings,
some "Authorities" became "Untrusted" and
_all_ the "Servers" became "Untrusted" too.

All is ok in firefox.
% nixos-version 
15.09.897.aa2d714 (Dingo)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12298
