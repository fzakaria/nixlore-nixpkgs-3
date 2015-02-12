From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update gnupg21 package to gpg-2.1.2
Date: Thu, 12 Feb 2015 18:08:29 +0000
Message-ID: <6315.c74120801@nixpkgs.nixlore.dev>
In-Reply-To: <6315@nixpkgs.nixlore.dev>
References: <6315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6315#issuecomment-74120801
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

running `gpg2 --list-keys <some key>` for example prints a warning that the version is a dev version and shouldn't be used for production keys.
