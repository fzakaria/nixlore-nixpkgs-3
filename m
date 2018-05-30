From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE will not automatically update it's start menu
Date: Wed, 30 May 2018 13:18:53 +0000
Message-ID: <40915.c393158306@nixpkgs.nixlore.dev>
In-Reply-To: <40915@nixpkgs.nixlore.dev>
References: <40915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40915#issuecomment-393158306
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps getting a list of users and then executing `kbuildsycoca5` for each (valid) user?
Or is there a way to check which user executed the `(sudo?) nixos-rebuild` command?
