From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Duplicati service user
Date: Tue, 25 Jun 2019 12:29:17 +0000
Message-ID: <43615.c505422703@nixpkgs.nixlore.dev>
In-Reply-To: <43615@nixpkgs.nixlore.dev>
References: <43615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43615#issuecomment-505422703
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've pushed e8916cc6af7daf2de5008f3063441c8b3f00e9ac and I'm using root to run the backup as I need to do cross-user backups.

I believe duplicati should run the backup under root, but web under normal user, but that's an upstream issue.
