From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: okular: Unable to open (Drawing|Annotating)Tools XML when being run via nix-shell
Date: Mon, 30 Oct 2017 16:44:31 +0000
Message-ID: <30977.c340506673@nixpkgs.nixlore.dev>
In-Reply-To: <30977@nixpkgs.nixlore.dev>
References: <30977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30977#issuecomment-340506673
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

might be related to #24472 (although I can't find the mentioned `wrapProgramsHook` branch), and also on [how okular stores annotations](https://docs.kde.org/trunk5/en/kdegraphics/okular/annotations.html) (in the internal local data folder, instead of next to the PDF).
