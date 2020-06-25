From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QGIS problem with ~/.qgis2/qgis.db permissions
Date: Thu, 25 Jun 2020 15:16:20 +0000
Message-ID: <37042.c649615209@nixpkgs.nixlore.dev>
In-Reply-To: <37042@nixpkgs.nixlore.dev>
References: <37042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37042#issuecomment-649615209
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lopsided98 I’ll try to have a look ASAP.

I can reproduce the issue, note sure why the original fix does not cover it.

In the meantime you can `chmod -R u+w ~/.local/share/QGIS` as a work around.
