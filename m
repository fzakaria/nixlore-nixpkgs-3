From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia module: set LD_LIBRARY_PATH
Date: Mon, 02 Sep 2019 17:27:07 +0000
Message-ID: <67893.c527210443@nixpkgs.nixlore.dev>
In-Reply-To: <67893@nixpkgs.nixlore.dev>
References: <67893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67893#issuecomment-527210443
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, if we keep the `LD_LIBRARY_PATH` for 19.09 and backport `addOpenGLRunpath` fixes to 19.09, then the "older applications not working without LD_LIBRARY_PATH" problem will not be after the upgrade to the next release, where `LD_LIBRARY_PATH` finally disappears, assuming one is not using applications older than 19.09.
