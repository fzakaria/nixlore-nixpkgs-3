From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Set a default value for MAIL in environment.variables
Date: Sat, 19 Mar 2016 17:03:46 +0000
Message-ID: <14051.c198750111@nixpkgs.nixlore.dev>
In-Reply-To: <14051@nixpkgs.nixlore.dev>
References: <14051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14051#issuecomment-198750111
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not fix `mutt` to expect the mailbox in a proper place so that it doesn't depend on such an environment variable?
