From: "sam-willis" <sam-willis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mixxx fails to open
Date: Thu, 01 Aug 2019 00:00:39 +0000
Message-ID: <65667.c517065986@nixpkgs.nixlore.dev>
In-Reply-To: <65667@nixpkgs.nixlore.dev>
References: <65667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65667#issuecomment-517065986
X-GitHub-Login: sam-willis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm running `env QT_PLUGIN_PATH={qtbase.bin}/${qtbase.qtPluginPrefix} mixxx` for example on my machine `env QT_PLUGIN_PATH=/nix/store/g83143pyn6sc1x1nqqjcamap4c2b1rbw-qtbase-5.12.0-bin/lib/qt-5.12/plugins/ mixxx` works.
