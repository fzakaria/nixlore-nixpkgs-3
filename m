From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages.django: 1.11 -> 2.2
Date: Tue, 04 Feb 2020 16:13:40 +0000
Message-ID: <78711.c581986682@nixpkgs.nixlore.dev>
In-Reply-To: <78711@nixpkgs.nixlore.dev>
References: <78711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78711#issuecomment-581986682
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR tends to break multiple packages (among them `mailan-web`), which is unfortunate.

I would prefer to have then broken “now” and make sure that what we ship can be supported for the lifetime of `release-20.03`, but that is a personal opinion.

@jonringer @FRidh  any thought on that ?
