From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kde-applications: 18.04.03 -> 18.08.0
Date: Thu, 23 Aug 2018 18:00:06 +0000
Message-ID: <45376.c415512596@nixpkgs.nixlore.dev>
In-Reply-To: <45376@nixpkgs.nixlore.dev>
References: <45376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45376#issuecomment-415512596
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could remove the patch, the package required `cmakeFlags = [ "-DCMAKE_SKIP_BUILD_RPATH=OFF" ];`, so that we have the correct RPATH while building.
