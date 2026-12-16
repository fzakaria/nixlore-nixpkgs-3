From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arcanist: patch php and sh shebangs
Date: Wed, 16 Dec 2026 00:22:15 +0000
Message-ID: <601317.c7754457095@nixpkgs.nixlore.dev>
In-Reply-To: <601317@nixpkgs.nixlore.dev>
References: <601317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601317#issuecomment-7754457095
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Diffoscope shows new shebangs and store paths changes. Also rg for shebangs, all the ones that are left are in a **test** directory, so seems fine to leave them.

They are also not marked as executable, which was part of my `find` / `grep` strategy.
