From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Jetbrains IDE 2019.3.1 now crashes when launched with splash
Date: Thu, 16 Jan 2020 11:20:45 +0000
Message-ID: <77815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77815
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pretty much our jetbrains IDEs are affected by https://github.com/dubreuia/intellij-plugin-save-actions/issues/289

was able to get pycharm-community to work by doing: `pycharm-community nosplash`, but still annoying

regression(although upstream regression) introduced #73879

cc @kolaente  @Lassulus

---
GitHub: https://github.com/NixOS/nixpkgs/issues/77815
