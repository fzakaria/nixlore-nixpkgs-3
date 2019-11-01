From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rubyPackages: remove global v8 pinning
Date: Fri, 01 Nov 2019 14:39:08 +0000
Message-ID: <72419.c548812251@nixpkgs.nixlore.dev>
In-Reply-To: <72419@nixpkgs.nixlore.dev>
References: <72419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72419#issuecomment-548812251
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should probably backport the ruby v8 change (or something only applying for gitlab, don't know what could break) into 19.09, to fix GitLab there on aarch64, too.
