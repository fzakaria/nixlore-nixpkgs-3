From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Use KDE 5 for the graphical installation DVD
Date: Tue, 15 Nov 2016 20:58:48 +0000
Message-ID: <20433.c260765875@nixpkgs.nixlore.dev>
In-Reply-To: <20433@nixpkgs.nixlore.dev>
References: <20433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20433#issuecomment-260765875
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I was wondering about Qt 4. It looks like it's pulled in by Okular (which also pulls in kdelibs4) and `breeze-qt4` and `phonon-backend-gstreamer-qt4`. Can the latter 2 be disabled somehow?
