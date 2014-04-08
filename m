From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Old PostgreSQL installations no longer work
Date: Tue, 08 Apr 2014 11:19:26 +0000
Message-ID: <2097.c39836470@nixpkgs.nixlore.dev>
In-Reply-To: <2097@nixpkgs.nixlore.dev>
References: <2097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2097#issuecomment-39836470
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or just have our postStart create a `postgres` user in addition to the `root` user, and continue to use `root` for checking whether the server is up, for the time being?
