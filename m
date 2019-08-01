From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] scikits-odes: init at 2.4.0
Date: Thu, 01 Aug 2019 12:35:42 +0000
Message-ID: <64195.c517267598@nixpkgs.nixlore.dev>
In-Reply-To: <64195@nixpkgs.nixlore.dev>
References: <64195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64195#issuecomment-517267598
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CMake can be convinced to use a working RUNPATH during `testPhase`, by following https://gitlab.kitware.com/cmake/community/wikis/doc/cmake/RPATH-handling#always-full-rpath. I opened https://github.com/LLNL/sundials/pull/19 upstream.
