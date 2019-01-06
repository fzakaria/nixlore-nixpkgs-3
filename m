From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LibreOffice fails with FontConfig error
Date: Sun, 06 Jan 2019 13:08:12 +0000
Message-ID: <53354.c451740377@nixpkgs.nixlore.dev>
In-Reply-To: <53354@nixpkgs.nixlore.dev>
References: <53354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53354#issuecomment-451740377
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm. What is the `libreoffice` store path? Could not reproduce with `/nix/store/62bvwgyz0f036msl93bayaa12cgi556s-libreoffice-6.0.7.3` and `nix-shell -I nixpkgs=… -p libreoffice --run soffice`

Not sure what to ask about global `fonts.conf`…
