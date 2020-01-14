From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stdenv: make darwin builds reproducable
Date: Tue, 14 Jan 2020 10:57:34 +0000
Message-ID: <77632.r342445898@nixpkgs.nixlore.dev>
In-Reply-To: <77632@nixpkgs.nixlore.dev>
References: <77632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77632#pullrequestreview-342445898
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

According to https://cmake.org/cmake/help/latest/variable/CMAKE_OSX_DEPLOYMENT_TARGET.html
the `CMAKE_OSX_DEPLOYMENT_TARGET` will be initialized from `MACOSX_DEPLOYMENT_TARGET`, so it should be safe to remove those flags from the affected packages.
