From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: Wrap with GAppsHook
Date: Sun, 19 Aug 2018 07:59:30 +0000
Message-ID: <45289.c414110856@nixpkgs.nixlore.dev>
In-Reply-To: <45289@nixpkgs.nixlore.dev>
References: <45289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45289#issuecomment-414110856
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least for me, #45286 only appeared after the upgrade to vscode 1.26.0.  18.03 is on vscode 1.23.0, so it should be fine.  I think we only need to backport this fix if we also upgrade vscode on the release branch.
