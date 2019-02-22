From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: 3.12.1 -> 3.13.4
Date: Fri, 22 Feb 2019 15:51:22 +0000
Message-ID: <56059.c466444191@nixpkgs.nixlore.dev>
In-Reply-To: <56059@nixpkgs.nixlore.dev>
References: <56059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56059#issuecomment-466444191
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also fixes the "Syntax error in cmake code when parsing string ```\makeindex```" when runinng Doxygen from CMake as currently present in unstable.

More info here:
https://gitlab.kitware.com/cmake/cmake/issues/18738
