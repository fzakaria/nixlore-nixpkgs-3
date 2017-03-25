From: "xekoukou" <xekoukou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Have git ask password in the terminal as the default option.
Date: Sat, 25 Mar 2017 06:39:32 +0000
Message-ID: <24311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24311
X-GitHub-Login: xekoukou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Currently git pops a window so that we give the password and username because it uses the ```SSH_ASKPASS``` variable (```x11-ssh-askpass```). Instead it should ask for them in the terminal.

https://superuser.com/questions/758039/git-push-pull-keeps-on-trying-to-produce-gui-window

### Steps to reproduce

```git push```


## Technical details

* System: (NixOS: `17.03` )

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24311
