From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libcurl: Honor $SSL_CERT_FILE
Date: Wed, 19 Nov 2014 13:47:34 +0000
Message-ID: <5047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5047
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes libcurl search `getenv("SSL_CERT_FILE")` for https urls. 

I'm submitting this as a pull request as I'm not 100% sure there aren't any security implications from this.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5047
base-commit: 5e5346bfd7afb9857b864c8b35fd12057c88f70c
