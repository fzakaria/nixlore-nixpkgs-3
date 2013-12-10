From: "coroa" <coroa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nm-applet doesn't run due to missing schema
Date: Tue, 10 Dec 2013 16:46:25 +0000
Message-ID: <1355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1355
X-GitHub-Login: coroa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the nm-applet from current channel-nixos errors out with 

(.nm-applet-wrapped:4399): GLib-GIO-ERROR **: Settings schema 'org.gnome.nm-applet' is not installed

zsh: trace trap  nm-applet

there is a open pull request #1346 which also wants to fix schemas. might this address the same problem?

cheers,
jonas

@Phreedom @rickynils

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1355
