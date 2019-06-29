From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redshift-wlroots: init at 1.12
Date: Sat, 29 Jun 2019 19:07:48 +0000
Message-ID: <63926.r256047503@nixpkgs.nixlore.dev>
In-Reply-To: <63926@nixpkgs.nixlore.dev>
References: <63926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63926#pullrequestreview-256047503
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

It doesn't seem like it builds the wayland parts, as the dependencies are missing (https://github.com/minus7/redshift/commit/eecbfedac48f827e96ad5e151de8f41f6cd3af66#diff-67e997bcfdac55191033d57a16d1408aR70) as well as the `--enable-wayland` configure flag.

You haven't tried to run it yet, right?
