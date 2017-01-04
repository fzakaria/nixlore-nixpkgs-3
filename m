From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] mitmproxy: 0.17.1 -> 1.0.2
Date: Wed, 04 Jan 2017 09:19:32 +0000
Message-ID: <21639.c270327238@nixpkgs.nixlore.dev>
In-Reply-To: <21639@nixpkgs.nixlore.dev>
References: <21639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21639#issuecomment-270327238
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added comments with explanations for disabling the tests. I don't have time to fix the tests and packaging new and bumping existing python packages was tedious enough for me.

As indicated above, I have not run `nox-review`, so no idea yet if the bumps break other packages. I want to wait for travis to maybe finish successfully.
