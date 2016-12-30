From: "paperdigits" <paperdigits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darktable: 2.0.7 -> 2.2.0
Date: Fri, 30 Dec 2016 19:00:27 +0000
Message-ID: <21433.c269808922@nixpkgs.nixlore.dev>
In-Reply-To: <21433@nixpkgs.nixlore.dev>
References: <21433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21433#issuecomment-269808922
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps something like `cmakeFlags = [ "-DCMAKE_SKIP_BUILD_RPATH=OFF" ];` might help?

or maybe  set `LD_LIBRARY_PATH`?
