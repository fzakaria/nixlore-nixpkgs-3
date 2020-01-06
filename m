From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "python: gym: 0.15.3 -> 0.15.4"
Date: Mon, 06 Jan 2020 21:12:26 +0000
Message-ID: <77049.c571316501@nixpkgs.nixlore.dev>
In-Reply-To: <77049@nixpkgs.nixlore.dev>
References: <77049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77049#issuecomment-571316501
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is intended to prevent the pypi update script from targeting this. Even with an assert, this file will be updated. The other option would be to do FetchFromGitHub
