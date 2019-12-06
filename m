From: "leira" <leira@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Clojure's_maven_cache_.m2_folder_is_under_$HOME/=E2=80=99?= =?utf-8?q?=3F=E2=80=99_folder?=
Date: Fri, 06 Dec 2019 07:28:14 +0000
Message-ID: <75011.c562464758@nixpkgs.nixlore.dev>
In-Reply-To: <75011@nixpkgs.nixlore.dev>
References: <75011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75011#issuecomment-562464758
X-GitHub-Login: leira
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@marsam, you misunderstood the issue. Please check the screenshot. There is a `'?'` folder under $HOME. `.m2` folder is under this `'?'`, the full path to it is `$HOME/\?/.m2`.

Or are you suggesting that `${user.home}` is mapped to `$HOME/\?` for some reason?
