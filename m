From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add ledger_agent, trezor_agent and keepkey_agent packages
Date: Fri, 08 Nov 2019 22:00:53 +0000
Message-ID: <69153.r314482792@nixpkgs.nixlore.dev>
In-Reply-To: <69153@nixpkgs.nixlore.dev>
References: <69153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69153#pullrequestreview-314482792
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

otherwise LGTM, weird that they have wheel in install_requires, should be in setup_requires... but that's an upstream issue
