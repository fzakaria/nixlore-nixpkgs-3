From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matomo: 3.11.0 -> 3.13.0
Date: Wed, 11 Dec 2019 06:12:07 +0000
Message-ID: <74319.r330316223@nixpkgs.nixlore.dev>
In-Reply-To: <74319@nixpkgs.nixlore.dev>
References: <74319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74319#pullrequestreview-330316223
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks to all for testing that Matomo 3.13 indeed fixes our problems with 3.12. Let's rework and rethink PermissionsStartOnly / the PreStart script later. I did not know of stateVersion at the time which would have been the right thing to do, but we can probably start to just drop the migration code and maybe even the piwik aliases by now as 19.09 is the second stable release with the renaming.
