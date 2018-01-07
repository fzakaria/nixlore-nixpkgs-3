From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leo-editor: 5.5 -> 5.6, add docutils and use pyqt56
Date: Sun, 07 Jan 2018 23:27:02 +0000
Message-ID: <30031.c355861779@nixpkgs.nixlore.dev>
In-Reply-To: <30031@nixpkgs.nixlore.dev>
References: <30031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30031#issuecomment-355861779
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the delay--pushed new commit, quite a bit simpler!

Turns out there's already a `pyqt56` in the python package set, so just using that instead.
