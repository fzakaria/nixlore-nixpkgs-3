From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mypy: 0.761 -> 0.770
Date: Fri, 27 Mar 2020 00:41:21 +0000
Message-ID: <83074.c604757155@nixpkgs.nixlore.dev>
In-Reply-To: <83074@nixpkgs.nixlore.dev>
References: <83074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83074#issuecomment-604757155
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update moved the goal posts and the test infrastructure now fails to validate before being run.

 * https://hydra.nixos.org/build/115540033/nixlog/15

(Found through a bisect.)
