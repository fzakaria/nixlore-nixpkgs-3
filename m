From: "jflanglois" <jflanglois@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] chromium: fix widevine
Date: Sun, 05 May 2019 17:53:49 +0000
Message-ID: <60833.c489448347@nixpkgs.nixlore.dev>
In-Reply-To: <60833@nixpkgs.nixlore.dev>
References: <60833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60833#issuecomment-489448347
X-GitHub-Login: jflanglois
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wrote up a version with `symlinkJoin`, but I'm not sure if it works yet because build times are so long (why would chromium vendor all of their dependencies??). I will build over the coming days. I'll leave it up to maintainers/committers to decide if they want to merge this version first or wait to see how the symlink version goes.
