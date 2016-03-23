From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jre requiring X11 on OSX
Date: Wed, 23 Mar 2016 15:00:23 +0000
Message-ID: <14163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14163
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### System:

 `darwin ; nix 1.11.2 ; channels/nixpkgs-unstable`
### Steps to reproduce:

```
$ nix-env -i groovy
$ groovysh
```
#### Expected:

groovy shell starts
#### Actual

This will open a dialogue telling me that I need to install X11 to run Java. If I build groovy with `jre8` instead of `jre` it works.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14163
