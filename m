From: "MP2E" <MP2E@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zsh : promptinit and compinit definition files not found
Date: Sun, 04 Jan 2015 09:55:49 +0000
Message-ID: <5571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5571
X-GitHub-Login: MP2E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upon updating to the newest nixpkgs this evening I now receive warnings when I open zsh

```
/etc/zshrc:12: promptinit: function definition file not found
/home/cray/.zshrc:15: compinit: function definition file not found
/home/cray/.zshrc:16: promptinit: function definition file not found
```

Here is my configuration.nix : https://github.com/MP2E/nix-projects/blob/master/nixos-config/configuration.nix

Perhaps related to 766207ca1d52db37df5ca17b9bd3bd21a03dfafd? I'll do some bisecting and report back.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5571
