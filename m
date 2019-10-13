From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GTK2 / XFCE 4.14 Adwaita and Adwaita-dark theme has colors mixed up
Date: Sun, 13 Oct 2019 18:57:13 +0000
Message-ID: <70922.c541446994@nixpkgs.nixlore.dev>
In-Reply-To: <70922@nixpkgs.nixlore.dev>
References: <70922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70922#issuecomment-541446994
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup, unsetting `GTK_EXE_PREFIX` and `GTK_DATA_PREFIX` will fix that.
