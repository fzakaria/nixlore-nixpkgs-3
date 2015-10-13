From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't start display-manager.service on LiveCD
Date: Tue, 13 Oct 2015 19:18:19 +0000
Message-ID: <10381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10381
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When starting `display-manager.service` on a LiveCD, I get errors along the lines of:

```
Starting X11 ...
Started X11 Server.
Multiple occurrences of section [X-*-Core] in /nix/store/...-kdmrc. Consider merging them.
Multiple occurrences of section [Shutdown] in /nix/store/...-kdmrc. Consider merging them.
Multiple occurrences of section [X-*-Core] in /nix/store/...-kdmrc. Consider merging them.
Multiple occurrences of key 'Session' in section [X-*-Core] of /nix/store/...-kdmrc
Multiple occurrences of key 'AllowRootLogin' in section [X-*-Core] of /nix/store/...-kdmrc
Multiple occurrences of key 'SessionDirs' in section [X-*-Core] of /nix/store/...-kdmrc
Multiple occurrences of section [X-*-Greeter] in /nix/store/...-kdmrc. Consider merging them.
Multiple occurrences of section [X-:*-Core] in /nix/store/...-kdmrc. Consider merging them.
Multiple occurrences of key 'ServerCmd' in section [X-:*-Core] of /nix/store/...-kdmrc
X server died during startup
X server for display :0 cannot be started. session disabled
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10381
