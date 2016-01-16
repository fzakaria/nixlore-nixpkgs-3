From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kde5 : module org.kde.bluezqt is not installed
Date: Sat, 16 Jan 2016 20:54:08 +0000
Message-ID: <12415.c172257216@nixpkgs.nixlore.dev>
In-Reply-To: <12415@nixpkgs.nixlore.dev>
References: <12415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12415#issuecomment-172257216
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `bluedevil` isn't propagating its `bluezqt` dependency.
