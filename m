From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tarsnap service: fix multiple simultaneous archives with a single key
Date: Thu, 29 Sep 2016 23:36:57 +0000
Message-ID: <19089.c250622061@nixpkgs.nixlore.dev>
In-Reply-To: <19089@nixpkgs.nixlore.dev>
References: <19089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19089#issuecomment-250622061
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Other possibly important non-compatibilities are that there are now multiple services named `tarsnap-smth` instead of one generic `tarsnap-${smth}` -- this is needed to substitute cache directory and other values properly.
