From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove enabling of logToFile for every display manager
Date: Tue, 13 Nov 2018 22:32:11 +0000
Message-ID: <50033.c438463808@nixpkgs.nixlore.dev>
In-Reply-To: <50033@nixpkgs.nixlore.dev>
References: <50033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50033#issuecomment-438463808
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The first introduction of this was in https://github.com/nixos/nixpkgs/commit/2e088aa2779a91b787a44fd9e3f44a9ef2f2edd9#diff-12d91a9ce5bfb436f1bfb642126ea347R93 (later `logsXsession` has been renamed to `logToFile`). I can't find any reason this was done, so I think it's fine to merge this.
