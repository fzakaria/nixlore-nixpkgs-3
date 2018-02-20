From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libinput-gestures: init at 2.32
Date: Tue, 20 Feb 2018 00:18:24 +0000
Message-ID: <34687.c366832675@nixpkgs.nixlore.dev>
In-Reply-To: <34687@nixpkgs.nixlore.dev>
References: <34687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34687#issuecomment-366832675
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Super, for the last item, just patch this line: https://github.com/bulletmark/libinput-gestures/blob/master/libinput-gestures#L13 instead of using ```--argv0```.
