From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-engines.mozc: build protobuf dependency using clang.
Date: Fri, 01 Apr 2016 17:08:49 +0000
Message-ID: <14373.c204473828@nixpkgs.nixlore.dev>
In-Reply-To: <14373@nixpkgs.nixlore.dev>
References: <14373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14373#issuecomment-204473828
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not really sure whether overriding protobuf's stdenv is the right solution here.  Should we expect clang to be able to link against system C++ libraries?
