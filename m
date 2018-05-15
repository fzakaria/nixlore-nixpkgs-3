From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: Fix build and setup hook
Date: Tue, 15 May 2018 22:28:06 +0000
Message-ID: <40566.c389333574@nixpkgs.nixlore.dev>
In-Reply-To: <40566@nixpkgs.nixlore.dev>
References: <40566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40566#issuecomment-389333574
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer which/how? If I cancel and old staging job won't it also cancel new staging builds that happened to be the same (e.g. Linux ones)? Conversely, all the mac ones should have failed? Hopefully CMake failed on all platforms so there's no queued builds involving the old version.
