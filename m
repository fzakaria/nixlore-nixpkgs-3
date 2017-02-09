From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No in-build execution for CMake managed builds
Date: Thu, 09 Feb 2017 18:55:54 +0000
Message-ID: <22060.c278737520@nixpkgs.nixlore.dev>
In-Reply-To: <22060@nixpkgs.nixlore.dev>
References: <22060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22060#issuecomment-278737520
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only if CMake would use RPATH for local and RUNPATH for global dependencies. But CMake uses put all the dependencies into RUNPATH.

No I have no solution.
I think we should document the limitation.
