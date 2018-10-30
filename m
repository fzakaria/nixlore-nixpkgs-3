From: "typetetris" <typetetris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ddclient: Fix #49258
Date: Tue, 30 Oct 2018 21:32:00 +0000
Message-ID: <49312.c434477777@nixpkgs.nixlore.dev>
In-Reply-To: <49312@nixpkgs.nixlore.dev>
References: <49312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49312#issuecomment-434477777
X-GitHub-Login: typetetris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `mkChangedOptionModule` is even more appropriate, as there is only one old option, which needs to get merged?
