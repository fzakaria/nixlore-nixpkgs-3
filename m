From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt5Full broken on master and release-16.09
Date: Tue, 06 Sep 2016 19:54:37 +0000
Message-ID: <18367.c245069862@nixpkgs.nixlore.dev>
In-Reply-To: <18367@nixpkgs.nixlore.dev>
References: <18367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18367#issuecomment-245069862
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that fixes it (`nix-build -A qt5Full` == success).
