From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add pkgsCross & pkgsLocal
Date: Mon, 02 Jul 2018 17:26:48 +0000
Message-ID: <42874.c401876518@nixpkgs.nixlore.dev>
In-Reply-To: <42874@nixpkgs.nixlore.dev>
References: <42874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42874#issuecomment-401876518
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a first step, we can move this into an overlay and have the tarballs job do a build without.
