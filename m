From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Use KDE 5 for the graphical installation DVD
Date: Tue, 15 Nov 2016 21:10:31 +0000
Message-ID: <20433.c260769126@nixpkgs.nixlore.dev>
In-Reply-To: <20433@nixpkgs.nixlore.dev>
References: <20433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20433#issuecomment-260769126
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks like it's pulled in by Okular

Yeah, unfortunately, KDE plans to continue releasing Qt 4-based applications until December 2017.

> and breeze-qt4 and phonon-backend-gstreamer-qt4. Can the latter 2 be disabled somehow?

Commit 8c3aa5a in this PR adds an option to disable them.
