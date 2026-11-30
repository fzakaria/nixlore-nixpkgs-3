From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchgit: miscellaneous tidying
Date: Mon, 30 Nov 2026 16:47:45 +0000
Message-ID: <595660.c7285239938@nixpkgs.nixlore.dev>
In-Reply-To: <595660@nixpkgs.nixlore.dev>
References: <595660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595660#issuecomment-7285239938
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261130164745.mLeB4f6ka1CyA4XXKGtQttQLYtzWkA6WIX1-BFu4wjY@z>

`tests.fetchgit.dumb-http-signed-tag` is currently failing. This is because the repository it tries to fetch from is currently offline. Fixing that is non-trivial per #426056 and #593518, but that failure is not caused by this PR.
