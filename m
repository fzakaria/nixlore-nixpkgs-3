From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/17]_flatpak:_1.4.2_=E2=86=92_1.6.1?=
Date: Sun, 09 Feb 2020 09:08:39 +0000
Message-ID: <79416.c583822298@nixpkgs.nixlore.dev>
In-Reply-To: <79416@nixpkgs.nixlore.dev>
References: <79416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79416#issuecomment-583822298
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out it was picking up the triggers from the system service :woman_facepalming: Now ostree and flatpak tests pass in my profile, trying installed tests. Marked the xdg-desktop-portal as broken since there is too many patches needed.
