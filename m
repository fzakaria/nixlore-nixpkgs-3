From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix sage dependencies
Date: Thu, 31 Oct 2019 15:54:03 +0000
Message-ID: <72357.c548442966@nixpkgs.nixlore.dev>
In-Reply-To: <72357@nixpkgs.nixlore.dev>
References: <72357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72357#issuecomment-548442966
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for the update script, one possible solution is to only apply the bumps if the basename of the path is "default.nix", other variations are likely meant to not be bumped
