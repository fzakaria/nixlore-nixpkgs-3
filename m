From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clementine: misses gstreamer plugins to play flac.
Date: Tue, 08 May 2018 11:18:22 +0000
Message-ID: <39960.c387369997@nixpkgs.nixlore.dev>
In-Reply-To: <39960@nixpkgs.nixlore.dev>
References: <39960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39960#issuecomment-387369997
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Clementine is in a fairly bad state at the moment. I have a branch that moves it to qt5 where it can actually play audio but the UI stops updating after a while so the current situation is unfortunately "known broken and yet not flagged as such"...
