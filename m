From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pycurl: disable flakey memory tests
Date: Sat, 26 Oct 2019 20:37:36 +0000
Message-ID: <72039.r307542777@nixpkgs.nixlore.dev>
In-Reply-To: <72039@nixpkgs.nixlore.dev>
References: <72039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72039#pullrequestreview-307542777
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This will probably be insufficient, as there are other kinds of failing tests; see eg. https://github.com/NixOS/nixpkgs/issues/55945#issuecomment-546607633. I don't know if anyone has figured out a common cause yet, but if not, we should probably just disable the tests entirely so as to not break builds?
