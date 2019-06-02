From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xdg-icon-resource install: cannot touch '/homeless-shelter/.local/share/icons/hicolor/.xdg-icon-resource-dummy'
Date: Sun, 02 Jun 2019 11:56:50 +0000
Message-ID: <62495.c498024447@nixpkgs.nixlore.dev>
In-Reply-To: <62495@nixpkgs.nixlore.dev>
References: <62495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62495#issuecomment-498024447
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`HOME=/homeless-shelter` by default. You can try to set `HOME=$TEMPDIR` or `XDG_DATA_HOME=$TEMPDIR` to avoid this issue.
