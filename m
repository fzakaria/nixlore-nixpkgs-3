From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Add nix packages for plugins for Jenkins + allow using them in the service config.
Date: Mon, 01 Feb 2016 11:55:21 +0000
Message-ID: <12743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12743
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a script to regenerate the plugin list here: https://github.com/teh/jenkins-plugins-to-nix

I'm planning on improving the script slightly to emit the correct dependencies but as it stands this patch is already quite useful (and tested+ used by us in production) so I decided to do a PR now.

One large downside of this patch is that we do binary downloads of plugins but I don't think we can do much about that until we have Java packaging sorted out.

@coreyoconnor you seem to be the main Jenkins maintainer so pinging you.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12743
base-commit: a9618d217fa84d14331a94f9bc61b7b6152ed110
