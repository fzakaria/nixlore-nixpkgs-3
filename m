From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.{qtwebengine, qtwebkit}: fix -Wno-class-memaccess warning for clang
Date: Mon, 07 Oct 2019 03:49:45 +0000
Message-ID: <70544.r297894595@nixpkgs.nixlore.dev>
In-Reply-To: <70544@nixpkgs.nixlore.dev>
References: <70544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70544#pullrequestreview-297894595
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested this on darwin. As expected, this doesn't fix the builds.
