From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] acme service: letsencrypt cert auto-renewal with simp_le
Date: Sun, 13 Dec 2015 14:04:46 +0000
Message-ID: <11506.c164261898@nixpkgs.nixlore.dev>
In-Reply-To: <11506@nixpkgs.nixlore.dev>
References: <11506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11506#issuecomment-164261898
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed with a small fix in https://github.com/NixOS/nixpkgs/commit/52505823969c9f7462fbb7efd5f36e32ca92b581. Works for me both for initial certificate and for checking (when `postRun` hook is skipped). Thank you for the work, @fpletz!
