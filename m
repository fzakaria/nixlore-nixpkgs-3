From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lost git over ssh access to GitLab after update
Date: Thu, 19 Dec 2019 22:17:19 +0000
Message-ID: <74978.c567702203@nixpkgs.nixlore.dev>
In-Reply-To: <74978@nixpkgs.nixlore.dev>
References: <74978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74978#issuecomment-567702203
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mawis shouldn't this already be the case in pkgs/applications/version-management/gitlab/remove-hardcoded-locations.patch:160? (both on master and 19.09)
