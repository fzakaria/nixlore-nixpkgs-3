From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lua51Packages builds failing on macOS
Date: Mon, 11 Feb 2019 19:55:00 +0000
Message-ID: <55553.c462470721@nixpkgs.nixlore.dev>
In-Reply-To: <55553@nixpkgs.nixlore.dev>
References: <55553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55553#issuecomment-462470721
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have sw_vers in nixpkgs, but we shouldn't use it. Since we want to keep builds stable across macOS releases we generally replace these calls with a constant instead.
