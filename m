From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MIME-type association: Calibre regularly makes itself the default application
Date: Mon, 27 Apr 2020 22:38:24 +0000
Message-ID: <85587.c620272213@nixpkgs.nixlore.dev>
In-Reply-To: <85587@nixpkgs.nixlore.dev>
References: <85587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85587#issuecomment-620272213
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer Yes, but there okular is always higher in the preference list.

Excerpt:

```
[Added Associations]
application/pdf=org.kde.okular.desktop;calibre-gui.desktop;okular.desktop;calibre.desktop;okularApplication_pdf.desktop;

[Default Applications]
application/pdf=/home/spiollinux/.nix-profile/share/applications/okularApplication_pdf.desktop
```
