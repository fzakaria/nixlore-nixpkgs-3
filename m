From: "craff" <craff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Submit/craff patches
Date: Fri, 07 Jun 2013 12:58:00 +0000
Message-ID: <582.c19105227@nixpkgs.nixlore.dev>
In-Reply-To: <582@nixpkgs.nixlore.dev>
References: <582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582#issuecomment-19105227
X-GitHub-Login: craff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Thu, Jun 06, 2013 at 01:47:40AM -0700, Peter Simons wrote:

> I'm not sure what you mean by "letting people reinstall the old one". Heimdal is a library that's linked into other software, and those other packages link whatever the `kerberos` attribute refers to. There is no easy way for users to change that. It is possible, of course, to edit  (or override) `all-packages.nix`, but if you do that, you lose the ability to get binary packages from Hydra, so it's very uncommon for people to do that.

Hello,

Heimdal is not only a library, its main purpose is to provide kerberos client/server and tools suit.
They are two implementation of kerberos client/serveur which are MIT kerberos and heimdal. It seems that
heimdal is the most popular nowdays.

Cheers,
Christophe
