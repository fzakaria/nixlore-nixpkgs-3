From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbec: init at 0.7.5
Date: Tue, 17 Sep 2019 23:47:31 +0000
Message-ID: <68717.r289605828@nixpkgs.nixlore.dev>
In-Reply-To: <68717@nixpkgs.nixlore.dev>
References: <68717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68717#pullrequestreview-289605828
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. Does this program try to call into any executables that are expected to be in PATH?
That's a common thing with cli tools.

Reviewed-by: worldofpeace <worldofpeace@users.noreply.github.com>
