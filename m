From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove redundant -DCMAKE_BUILD_TYPE=Release flags
Date: Thu, 25 Aug 2016 21:23:40 +0000
Message-ID: <18000.c242545234@nixpkgs.nixlore.dev>
In-Reply-To: <18000@nixpkgs.nixlore.dev>
References: <18000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18000#issuecomment-242545234
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why is this flag redundant? AFAIK, the default cmake build is not `Release`.
