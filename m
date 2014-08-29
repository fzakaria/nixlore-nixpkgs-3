From: "aragnon" <aragnon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: docker version fails because daemon is not running
Date: Fri, 29 Aug 2014 12:01:18 +0000
Message-ID: <3853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3853
X-GitHub-Login: aragnon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ docker version
Client version: 1.1.2
Client API version: 1.13
Go version (client): go1.3
Git commit (client): d84a070
2014/08/29 13:55:53 Get http:///var/run/docker.sock/v1.13/version: dial unix /var/run/docker.sock: no such file or directory
```

Docker installs, but how can one actually use it?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3853
