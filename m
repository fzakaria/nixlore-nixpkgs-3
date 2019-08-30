From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs-irony: fix build
Date: Fri, 30 Aug 2019 11:20:01 +0000
Message-ID: <67471.c526564306@nixpkgs.nixlore.dev>
In-Reply-To: <67471@nixpkgs.nixlore.dev>
References: <67471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67471#issuecomment-526564306
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ignore this, I have fixed the issue by adding `(require 'irony-cdb)` to my config
