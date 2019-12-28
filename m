From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] arrow-cpp: add pkgsStatic support
Date: Sat, 28 Dec 2019 18:31:08 +0000
Message-ID: <75798.c569440880@nixpkgs.nixlore.dev>
In-Reply-To: <75798@nixpkgs.nixlore.dev>
References: <75798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75798#issuecomment-569440880
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2 I changed the parameter names for `glfags` and `arrow-cpp` to `enableShared`. The other packages use CMake's builtin `BUILD_SHARED_LIBS` which is a boolean.
