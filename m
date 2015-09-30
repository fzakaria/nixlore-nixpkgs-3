From: "umazalakain" <umazalakain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow the user to set Transmission's home, download, incomplete and settings dirs
Date: Wed, 30 Sep 2015 18:46:36 +0000
Message-ID: <10144.c144504349@nixpkgs.nixlore.dev>
In-Reply-To: <10144@nixpkgs.nixlore.dev>
References: <10144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10144#issuecomment-144504349
X-GitHub-Login: umazalakain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra take a look at the PR that takes into account @bjornfor's suggestions: https://github.com/NixOS/nixpkgs/pull/10158

It creates and sets permissions for the directories specified by the user instead of the hard coded ones.
