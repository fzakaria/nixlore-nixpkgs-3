From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] displayManager, windowManager, desktopManager: use extensible option types
Date: Fri, 26 May 2017 22:55:43 +0000
Message-ID: <20271.c304404319@nixpkgs.nixlore.dev>
In-Reply-To: <20271@nixpkgs.nixlore.dev>
References: <20271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20271#issuecomment-304404319
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nbp I am not sure to understand, this PR is a rewrite of `displayManager.*.enable` options to use extensible option types (`displayManager.enable` with a `nullOr enum`).
For example: [Main declaration](https://github.com/NixOS/nixpkgs/pull/20271/files#diff-05435704a2787433f3120047d8dc2b35R174), [extended](https://github.com/NixOS/nixpkgs/pull/20271/files#diff-0c4953a282bb3a5938372dd9ee42e551R18) [declaratations](https://github.com/NixOS/nixpkgs/pull/20271/files#diff-bdfe8181844af1a5149c430df04c6db4R19).
