From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig: 0.1.1 -> 0.2.0
Date: Tue, 20 Mar 2018 15:40:06 +0000
Message-ID: <37352.c374645000@nixpkgs.nixlore.dev>
In-Reply-To: <37352@nixpkgs.nixlore.dev>
References: <37352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37352#issuecomment-374645000
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated this pull request to the recommended way of version locking.

The build failure above seems to have timed out building GCC. I do not understand why that would be a unique requirement to building this package.
