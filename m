From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] WIP: qt5.qtwebengine: Fix darwin build
Date: Tue, 08 May 2018 21:00:48 +0000
Message-ID: <40149.c387540918@nixpkgs.nixlore.dev>
In-Reply-To: <40149@nixpkgs.nixlore.dev>
References: <40149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40149#issuecomment-387540918
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok well that's getting closer. It's an issue with Chromium using Apple's proprietary OpenBSM. I just pushed a commit that hopefully fixes it.
