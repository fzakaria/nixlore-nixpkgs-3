From: "baodrate" <baodrate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: Fix updater patch to align with the new updater
Date: Mon, 14 Dec 2026 10:54:20 +0000
Message-ID: <596428.c7696186404@nixpkgs.nixlore.dev>
In-Reply-To: <596428@nixpkgs.nixlore.dev>
References: <596428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596428#issuecomment-7696186404
X-GitHub-Login: baodrate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`commandLineArgs` is still a package argument but doesn't seem to do anything now. It should probably be marked deprecated?
