From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/httpd: drop tomcat-connector httpd subservice
Date: Sat, 20 Jul 2019 16:56:35 +0000
Message-ID: <64052.c513483007@nixpkgs.nixlore.dev>
In-Reply-To: <64052@nixpkgs.nixlore.dev>
References: <64052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64052#issuecomment-513483007
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
else import (toString "${toString ./.}/${if svc ? serviceType then svc.serviceType else svc.serviceName}.nix");
```

Good grief!
