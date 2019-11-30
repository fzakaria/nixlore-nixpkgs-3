From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperwork: add missing dependency
Date: Sat, 30 Nov 2019 12:00:19 +0000
Message-ID: <72640.c559956412@nixpkgs.nixlore.dev>
In-Reply-To: <72640@nixpkgs.nixlore.dev>
References: <72640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72640#issuecomment-559956412
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pandas is actually a dependency of pyinsane2 which is gone with the next update of paperwork (#74732) so no need to backport.
