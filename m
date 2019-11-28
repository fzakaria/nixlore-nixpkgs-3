From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elisa: 0.4.2 -> 19.11.80
Date: Thu, 28 Nov 2019 03:49:49 +0000
Message-ID: <74206.r324042871@nixpkgs.nixlore.dev>
In-Reply-To: <74206@nixpkgs.nixlore.dev>
References: <74206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74206#pullrequestreview-324042871
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just seems to hang:

```
[nix-shell:/home/jon/.cache/nix-review/pr-74206]$ ./results/elisa/bin/elisa
QQmlApplicationEngine failed to load component
qrc:/qml/ElisaMainWindow.qml:185 Type HeaderBar unavailable
qrc:/qml/HeaderBar.qml:22 module "QtGraphicalEffects" is not installed
```
