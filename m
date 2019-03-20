From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ruby: export generic builder
Date: Wed, 20 Mar 2019 22:57:49 +0000
Message-ID: <55636.c475060751@nixpkgs.nixlore.dev>
In-Reply-To: <55636@nixpkgs.nixlore.dev>
References: <55636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55636#issuecomment-475060751
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Inlining the patches, which happens from 7297606ff7b to b7b4c44177e, makes the cache fail. Is that supposed to be that way? I don't entirely know why or should it be that way.

Possibly related; not sure -- why change from using rubyVersion to
versionNrs and versionStr?
