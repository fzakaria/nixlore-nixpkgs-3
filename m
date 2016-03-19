From: "neilmayhew" <neilmayhew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Set a default value for MAIL in environment.variables
Date: Sat, 19 Mar 2016 21:36:39 +0000
Message-ID: <14051.c198788027@nixpkgs.nixlore.dev>
In-Reply-To: <14051@nixpkgs.nixlore.dev>
References: <14051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14051#issuecomment-198788027
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whether or not `mutt` is changed to use a different location, I still think it makes sense for the OS to specify what it thinks is the standard location, rather than patching every MUA to know about it.
