From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maestral: init at 0.2.6
Date: Tue, 13 Aug 2019 05:30:42 +0000
Message-ID: <66420.c520694349@nixpkgs.nixlore.dev>
In-Reply-To: <66420@nixpkgs.nixlore.dev>
References: <66420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66420#issuecomment-520694349
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get this error when using nix-review:
```
[nix-shell:~/.cache/nix-review/pr-66420-1/results]$ maestral-gui
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

/nix/store/41qamhdbv4nl96qhzmrvjniswn8wh6j2-maestral-0.2.6/bin/maestral-gui: line 6: 15688 Aborted                 maestral gui
```
any ideas?
