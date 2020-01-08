From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirt: Failed to initialize a valid firewall backend
Date: Wed, 08 Jan 2020 15:36:22 +0000
Message-ID: <75878.c572124519@nixpkgs.nixlore.dev>
In-Reply-To: <75878@nixpkgs.nixlore.dev>
References: <75878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75878#issuecomment-572124519
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had the same issue with unstable. The overlay above fixed it. Do we just need a PR to staging-next that adds that environment variable to the build? I'll submit that PR if that is all that is necessary -- didn't see any submitted yet.
