From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-bundle: 0.3 -> 0.4
Date: Thu, 21 May 2020 08:05:40 +0000
Message-ID: <88440.r415955222@nixpkgs.nixlore.dev>
In-Reply-To: <88440@nixpkgs.nixlore.dev>
References: <88440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88440#pullrequestreview-415955222
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Builds and runs on NixOS. Produces shell script that self-extracts required nix store. Still has issues when running complicated applications (eg. Blender), but works great for all-in-one deployment to CLI applications.

Reviewed-by: tomberek <tomberek@users.noreply.github.com>
