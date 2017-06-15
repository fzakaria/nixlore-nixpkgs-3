From: "vaartis" <vaartis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] Bugzilla
Date: Thu, 15 Jun 2017 13:14:40 +0000
Message-ID: <26546.c308725743@nixpkgs.nixlore.dev>
In-Reply-To: <26546@nixpkgs.nixlore.dev>
References: <26546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26546#issuecomment-308725743
X-GitHub-Login: vaartis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm.. Is there any way to test httpd submodule without rebuilding whole system to the latest version from github (used it by setting `NIX_PATH` to checked out dir). Just importing bugzilla httpd submodule says that httpd's `documentRoot` and other do not exist..
