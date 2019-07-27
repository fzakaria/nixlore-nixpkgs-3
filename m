From: "titanous" <titanous@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccextractor: init at 0.88
Date: Sat, 27 Jul 2019 21:17:23 +0000
Message-ID: <65450.c515714202@nixpkgs.nixlore.dev>
In-Reply-To: <65450@nixpkgs.nixlore.dev>
References: <65450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65450#issuecomment-515714202
X-GitHub-Login: titanous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Comments addressed.

>I see `yum install -y libcurl-devel` listed as a dependency in tyre compilation instructions. Is there functionality missing from the application by not including?

Yes, there is an optional curl dependency, but the feature is undocumented and it's not clear what the use case is so I left it out.
