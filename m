From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QML2_IMPORT_PATH is not set by package qtquickcontrols2
Date: Mon, 29 Mar 2021 15:58:10 +0000
Message-ID: <28336.c809499347@nixpkgs.nixlore.dev>
In-Reply-To: <28336@nixpkgs.nixlore.dev>
References: <28336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28336#issuecomment-809499347
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please refer to the Nixpkgs manual [section](https://nixos.org/manual/nixpkgs/stable/#sec-language-qt) about packaging Qt applications, particularly the section labeled "Locating runtime dependencies" regarding `wrapQtAppsHook`.
