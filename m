From: "thequux" <thequux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Cmake paths patch 1/? (boost, aws-sdk-cpp)
Date: Tue, 14 Apr 2020 23:07:15 +0000
Message-ID: <85254.c613724266@nixpkgs.nixlore.dev>
In-Reply-To: <85254@nixpkgs.nixlore.dev>
References: <85254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85254#issuecomment-613724266
X-GitHub-Login: thequux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The aws-cpp-sdk one can be; it's designed to mangle the logic as little as possible. However, the boost patch is very nix-specific; bjam is not exactly my jam, so I didn't try to do a nice job of it, but rather make something that would be robust to upstream changes.
