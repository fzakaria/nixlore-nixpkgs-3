From: "griff" <griff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rspamd: Allow worker type to be proxy again
Date: Sun, 25 Nov 2018 15:12:21 +0000
Message-ID: <51012.c441447481@nixpkgs.nixlore.dev>
In-Reply-To: <51012@nixpkgs.nixlore.dev>
References: <51012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51012#issuecomment-441447481
X-GitHub-Login: griff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit has now been rewritten to use `apply` instead of `config.warnings`
