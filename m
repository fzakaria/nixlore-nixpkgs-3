From: "nightkr" <nightkr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libinput-gestures: init at 2.32
Date: Mon, 19 Feb 2018 23:05:20 +0000
Message-ID: <34687.c366823260@nixpkgs.nixlore.dev>
In-Reply-To: <34687@nixpkgs.nixlore.dev>
References: <34687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34687#issuecomment-366823260
X-GitHub-Login: nightkr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg I believe I've dealt with all your feedback now.
The only remaining concern is the manual renaming, which I can't seem to get rid of; even with `wrapProgram --argv0` it still thinks that it's called `.libinput-gestures-wrapped` rather than `libinput-gestures`.
