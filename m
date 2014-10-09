From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] update rust
Date: Thu, 09 Oct 2014 12:24:03 +0000
Message-ID: <4401.c58501197@nixpkgs.nixlore.dev>
In-Reply-To: <4401@nixpkgs.nixlore.dev>
References: <4401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4401#issuecomment-58501197
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jagajaga Sorry, but there are still 2 problems with this update:
1. According to Travis, it seems that the sha256 hash value in your update is not correct? You can see the log if you click on "Details" in the Travis CI status info at bottom of this PR. Or you can just use this link: https://travis-ci.org/NixOS/nixpkgs/builds/37431127#L519 (see line 519).
2. Can you also squash the commits into just one? It's overly verbose to have 2 separate commits for a simple update.

Thanks!
