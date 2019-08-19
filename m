From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_gnome-video-effects:_0.4.3_=E2=86=92_0.5.0?=
Date: Mon, 19 Aug 2019 17:05:03 +0000
Message-ID: <66934.c522667101@nixpkgs.nixlore.dev>
In-Reply-To: <66934@nixpkgs.nixlore.dev>
References: <66934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66934#issuecomment-522667101
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, you are right. Cheese relies on `XDG_DATA_DIRS` instead of the `.pc` file so that’s why the effects show up in there.
