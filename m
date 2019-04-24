From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plex: modernize package, support i686
Date: Wed, 24 Apr 2019 04:46:19 +0000
Message-ID: <60070.c486065982@nixpkgs.nixlore.dev>
In-Reply-To: <60070@nixpkgs.nixlore.dev>
References: <60070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60070#issuecomment-486065982
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See also #56565, which uses `buildFHSUserEnv`, since Plex downloads codec binaries at runtime which can't be patched at build time.
