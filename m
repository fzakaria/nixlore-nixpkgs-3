From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.python-Levenshtein: init at 0.12.0
Date: Wed, 21 Sep 2016 15:05:47 +0000
Message-ID: <18812.c248640873@nixpkgs.nixlore.dev>
In-Reply-To: <18812@nixpkgs.nixlore.dev>
References: <18812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18812#issuecomment-248640873
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Judging from the build log tests are not run. Please make sure tests are run. If there aren't any tests in the archive, add `doCheck = false;` as well as a comment stating this. If tests fail and you cannot fix them and want to disable them, then that is fine, but please include a comment in that case as well.
