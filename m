From: "dgarzon" <dgarzon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pipenv: add virualenv to propagatedBuildInputs.
Date: Wed, 24 Apr 2019 18:17:40 +0000
Message-ID: <60045.c486367697@nixpkgs.nixlore.dev>
In-Reply-To: <60045@nixpkgs.nixlore.dev>
References: <60045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60045#issuecomment-486367697
X-GitHub-Login: dgarzon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Furthermore, after testing this against a real project, I found that the `PYTHONPATH` being set is not correct, as it does not take into consideration the current working directory for a given project. I added a new commit to this PR to reflect the needed changes to make it work. Can we get this merged soon? @zimbatm @flokli . Thanks!
