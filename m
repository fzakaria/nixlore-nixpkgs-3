From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos 16.03 gitlab won't start
Date: Wed, 03 Aug 2016 20:25:33 +0000
Message-ID: <14478.c237361521@nixpkgs.nixlore.dev>
In-Reply-To: <14478@nixpkgs.nixlore.dev>
References: <14478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14478#issuecomment-237361521
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is some relevant log output missing. The application log path is just a warning even though it says error. We have a new version coming up on master but we will not backport this as quite some things in the ruby infrastructure has changed. Please update to 16.09 when available.
