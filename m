From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhparams module: initialize
Date: Tue, 14 Feb 2017 12:38:49 +0000
Message-ID: <22634.r21742466@nixpkgs.nixlore.dev>
In-Reply-To: <22634@nixpkgs.nixlore.dev>
References: <22634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22634#pullrequestreview-21742466
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Haven't tested but looks fine to me. It would be better IMHO if initialization step also happened in a systemd service and others would be `After`/`Wants` to increase parallelism but this way is fine too.

Reviewed-by: abbradar <abbradar@users.noreply.github.com>
