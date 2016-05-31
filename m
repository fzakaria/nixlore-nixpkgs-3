From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: running kde5 applications without kde as desktop manager
Date: Tue, 31 May 2016 16:21:34 +0000
Message-ID: <13715.c222741454@nixpkgs.nixlore.dev>
In-Reply-To: <13715@nixpkgs.nixlore.dev>
References: <13715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13715#issuecomment-222741454
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The missing-services issue has been fixed by propagating packages as necessary. The `XDG_CURRENT_DESKTOP` issue can be fixed by installing `qt56.qtbase.gtk`.
