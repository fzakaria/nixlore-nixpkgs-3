From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Install gsettings schemas
Date: Sat, 19 Jan 2019 12:28:01 +0000
Message-ID: <54082.c455776206@nixpkgs.nixlore.dev>
In-Reply-To: <54082@nixpkgs.nixlore.dev>
References: <54082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54082#issuecomment-455776206
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We'll probably try to wrap `dconf-editor` et. al. with a `$NIX_PROFILE` aware wrapper (https://github.com/NixOS/nixpkgs/pull/54083#issuecomment-455740518) instead.
