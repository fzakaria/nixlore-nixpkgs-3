From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] clementine-qt5: init at 1.3.1 - call for testers
Date: Wed, 07 Jun 2017 01:16:22 +0000
Message-ID: <22366.c306657997@nixpkgs.nixlore.dev>
In-Reply-To: <22366@nixpkgs.nixlore.dev>
References: <22366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22366#issuecomment-306657997
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel, couple of things:

Now the qt4 and qt5 versions are both compiling and launching correctly at the latest version (1.3.1) but they are both crashing on playback with a gstreamer assertion (see https://github.com/clementine-player/Clementine/issues/5753).

1. Are you otherwise OK to merge this when that is fixed?
2. Should we keep the qt4 as well or simply blow that away in favour of the qt5 version?
