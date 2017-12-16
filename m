From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP! dropbox: fix IOError
Date: Sat, 16 Dec 2017 02:22:48 +0000
Message-ID: <32726.r83963602@nixpkgs.nixlore.dev>
In-Reply-To: <32726@nixpkgs.nixlore.dev>
References: <32726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32726#pullrequestreview-83963602
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On second though, at least one of `zip` and `unzip` should be unnecessary to fix the error, and it is not unlikely that both are not necessary.
