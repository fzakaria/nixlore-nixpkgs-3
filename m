From: "moaxcp" <moaxcp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jbake version bump failed
Date: Thu, 19 Apr 2018 03:27:39 +0000
Message-ID: <39132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39132
X-GitHub-Login: moaxcp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I run jbake from unstable the executable exits with an error message. It prints

```
0 + n1 nixos # jbake

ERROR: JAVA_HOME is set to an invalid directory: /nix/store/psp8fy8mj9ldj93a795ldpzx9ryy09p2-oraclejdk-8u161

Please set the JAVA_HOME variable in your environment to match the
location of your Java installation.
```

I believe the script now needs JAVA_HOME set instead of replacing use of the java command.

https://github.com/NixOS/nixpkgs/blob/2a258e6cef19ab352d8a9d6df9344a4fcd7eafca/pkgs/development/tools/jbake/default.nix#L15

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39132
