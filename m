From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] czmq: Fix build with gcc-7
Date: Fri, 17 Nov 2017 09:16:43 +0000
Message-ID: <31765.c345188063@nixpkgs.nixlore.dev>
In-Reply-To: <31765@nixpkgs.nixlore.dev>
References: <31765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31765#issuecomment-345188063
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unless we may decide not to upgrade to GCC 7, I'd prefer to commit to master and staging; or commit to gcc-7 and periodically merge gcc-7 (except the gcc upgrade) to staging. This simplifies maintenance and ensures that the patches receive some user testing before the final switch to gcc 7.
