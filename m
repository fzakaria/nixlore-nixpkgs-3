From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5: embed path to mesa (libGL) in Qt mkspecs file
Date: Sat, 29 Aug 2015 19:57:05 +0000
Message-ID: <9524.c136034890@nixpkgs.nixlore.dev>
In-Reply-To: <9524@nixpkgs.nixlore.dev>
References: <9524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9524#issuecomment-136034890
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat: Yes, as long as LD_LIBRARY_PATH points to /run/opengl-driver/lib, that will be used instead of mesa. (I'll update the commit message to mention this.)
