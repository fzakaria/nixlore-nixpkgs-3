From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: enable texture floats by default
Date: Tue, 21 Mar 2017 15:14:06 +0000
Message-ID: <24162.c288110693@nixpkgs.nixlore.dev>
In-Reply-To: <24162@nixpkgs.nixlore.dev>
References: <24162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24162#issuecomment-288110693
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is a good step for now.

Do we have any examples of things that are left to user choice, but are built in multiple configurations to the binary cache?  We could have some sort of global patent flag similar to the unfree one, except both versions would go in the cache.  Would we just have to add `mesa_drivers_nopatent` to all-packages?
