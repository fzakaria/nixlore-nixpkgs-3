From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wordpress: replace the dbPassword option with dbPasswordFile
Date: Fri, 24 Mar 2017 16:23:04 +0000
Message-ID: <24146.c289070992@nixpkgs.nixlore.dev>
In-Reply-To: <24146@nixpkgs.nixlore.dev>
References: <24146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24146#issuecomment-289070992
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

love this concept, we should not stop at password(s) though. `wordpress` also contains other key materials as `AUTH_KEY`, `AUTH_SALT`, `...` shown here:

     https://api.wordpress.org/secret-key/1.1/salt/

same is true for owncloud/nextcloud and so on.
