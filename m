From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.19.2 -> 2.21.0
Date: Tue, 26 Feb 2019 15:25:45 +0000
Message-ID: <56376.c467482212@nixpkgs.nixlore.dev>
In-Reply-To: <56376@nixpkgs.nixlore.dev>
References: <56376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56376#issuecomment-467482212
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: I can confirm i18n is working. `git bisect`, a shell utility, is translating to my strings into my local language, and shell utilities respond correctly to the test variable, `GIT_TEST_GETTEXT_POISON=1`.

Additionally, I just rebuilt my system on top of the new git. After around 24h, it fully built and works fine.
