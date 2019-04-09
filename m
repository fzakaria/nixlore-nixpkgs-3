From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig: 0.3.0 -> 0.4.0
Date: Tue, 09 Apr 2019 06:39:07 +0000
Message-ID: <59198.r224214901@nixpkgs.nixlore.dev>
In-Reply-To: <59198@nixpkgs.nixlore.dev>
References: <59198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59198#pullrequestreview-224214901
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The default cmake build is Debug, which is fine considering this is the stage1 C++ compiler which really doesn't need to be Release. But Release would be fine too. I think it's fine either way.

Reviewed-by: andrewrk <andrewrk@users.noreply.github.com>
