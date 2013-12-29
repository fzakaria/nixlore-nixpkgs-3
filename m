From: "DerGuteMoritz" <DerGuteMoritz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `cacert` package does not provide the CAcert root certificate
Date: Sun, 29 Dec 2013 23:28:32 +0000
Message-ID: <1429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1429
X-GitHub-Login: DerGuteMoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was a bit confused that installing the `cacert` package installed all kinds of cerificates _except_  for the [CAcert root certificate](http://www.cacert.org/?id=3). It's a bit unfortunate that this package name is now already taken (`honest-achmed-certs` would have been a better name for that kind of package). How to proceed? Would it be fine with the nixpkgs guidelines to add the CAcert root certificate to the `cacert` package?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1429
