From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nethack: add qt support on linux
Date: Sun, 15 Jul 2018 21:09:42 +0000
Message-ID: <43558.r137278434@nixpkgs.nixlore.dev>
In-Reply-To: <43558@nixpkgs.nixlore.dev>
References: <43558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43558#pullrequestreview-137278434
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Nice work! :+1: 

Added a commit for wrapping the Qt plugin search path so it will still work if the Qt version of the system/environment is different.

Reviewed-by: fpletz <fpletz@users.noreply.github.com>
