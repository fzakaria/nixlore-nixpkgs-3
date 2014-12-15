From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Curl from bootstrap-tools can't resolve
Date: Mon, 15 Dec 2014 02:03:00 +0000
Message-ID: <5337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5337
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

/nix/store/ps3yvbfk1qb4r2hqvyngz25k71q8p56d-bootstrap-tools/bin/curl www.google.com

```
* Rebuilt URL to: www.google.com/
* Hostname was NOT found in DNS cache
* getaddrinfo(3) failed for www.google.com:80
* Couldn't resolve host 'www.google.com'
* Closing connection 0
curl: (6) Couldn't resolve host 'www.google.com
```

see: https://github.com/NixOS/nixpkgs/issues/5335

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5337
