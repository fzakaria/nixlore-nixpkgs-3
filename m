From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qt5.qtwebengine: fix on darwin (again)
Date: Sun, 03 Mar 2019 23:03:22 +0000
Message-ID: <56440.c469074755@nixpkgs.nixlore.dev>
In-Reply-To: <56440@nixpkgs.nixlore.dev>
References: <56440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56440#issuecomment-469074755
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the light of #56744 we don't need most of this. On master we would only need the "qt5.qtwebengine: disable platform check using patches". And, I guess, all of this can be backported to 19.03 if 10.12 SDK doesn't land there.
