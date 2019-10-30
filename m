From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Tifffile
Date: Wed, 30 Oct 2019 14:54:36 +0000
Message-ID: <62755.r309264134@nixpkgs.nixlore.dev>
In-Reply-To: <62755@nixpkgs.nixlore.dev>
References: <62755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62755#pullrequestreview-309264134
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I'm not mistaken, the Python 2.7 cases could be removed.
In addition, the transitive Python 2 compatibility is thus omitted. Currently this seems to affect only the PIMS Python module.
