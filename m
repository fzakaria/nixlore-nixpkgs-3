From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Paprefs does not work
Date: Fri, 05 Oct 2018 23:37:30 +0000
Message-ID: <47947.c427525834@nixpkgs.nixlore.dev>
In-Reply-To: <47947@nixpkgs.nixlore.dev>
References: <47947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47947#issuecomment-427525834
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both the KDE audio settings and paprefs probably call gconf for this, so it might make sense that paprefs wouldn't work either if the KDE settings don't.
