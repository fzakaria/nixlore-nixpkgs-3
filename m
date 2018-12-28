From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Dropbox requires firefox in nixpkgs
Date: Fri, 28 Dec 2018 11:45:02 +0000
Message-ID: <53004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53004
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Nixpkgs dropbox and dropbox-cli require firefox for installation (and use it as default browser for some reason). I'm using chromium and don't like having firefox in my system. Is there any way to get rid of this useless dependency? I think it should be quite easy to just drop Firefox from buildinputs and don't export BROWSER variable.

### Steps to reproduce

`nix run nixpkgs.dropbox`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53004
