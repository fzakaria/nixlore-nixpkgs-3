From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add new displaymanager: wtftw
Date: Sun, 19 Mar 2017 00:06:37 +0000
Message-ID: <15000.c287584321@nixpkgs.nixlore.dev>
In-Reply-To: <15000@nixpkgs.nixlore.dev>
References: <15000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15000#issuecomment-287584321
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cleaned up the package part and manually applied to master. It looks like doing anything useful requires overriding the derivation to add config patches — so the service without helpers for doing that may be of little use.
