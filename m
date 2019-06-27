From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] moodle: init at 3.7.1
Date: Thu, 27 Jun 2019 10:59:48 +0000
Message-ID: <63634.c506299637@nixpkgs.nixlore.dev>
In-Reply-To: <63634@nixpkgs.nixlore.dev>
References: <63634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63634#issuecomment-506299637
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pmiddend seems to be a issue with the `mysql` service potentially unrelated to `moodle`. Are you running a `mysql` database on your system? Abby mention in your configuration.nix? Please post output of `sudo journalctl -r -u mysql.service`.

EDIT: Have you by chance secured your `mysql` installation? If so this is an unrelated bug in master I have an upcoming PR to fix. More details to come.
