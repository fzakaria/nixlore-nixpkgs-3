From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cjdns module doesnt support multiple networks
Date: Wed, 11 Jan 2017 19:56:36 +0000
Message-ID: <21813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21813
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

At the moment, there can be one cjdns network only.  It would be nice, if one could configure many independent cjdns networks.

Now:
```
services.cjdns = {
   enable = true;
   ...
}
```
Multiple networks:
```
services.cjdns.networks = {
   home = {
      enable = true;
      ...
   };
   hyperboria = {
      enable = true;
      ...
   };
   test = {
      enable = true;
      ...
   };
}
````

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21813
