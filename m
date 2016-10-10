From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim module: init
Date: Mon, 10 Oct 2016 21:47:01 +0000
Message-ID: <19438.c252755016@nixpkgs.nixlore.dev>
In-Reply-To: <19438@nixpkgs.nixlore.dev>
References: <19438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19438#issuecomment-252755016
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes more sense if moved to the `programs` namespace, as it doesn't really provide a service (whereas the emacs module does).

The `install` option is redundant, imo.
