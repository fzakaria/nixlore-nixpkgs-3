From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchunpack: add fetchzip alias
Date: Wed, 22 Aug 2018 20:56:20 +0000
Message-ID: <45480.c415176847@nixpkgs.nixlore.dev>
In-Reply-To: <45480@nixpkgs.nixlore.dev>
References: <45480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45480#issuecomment-415176847
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:-1:   I fully agree that `fetchzip` isn't the perfect name for what it does, but don't think it's worth the effort of migrating to another name. We shouldn't introduce an alias unless we intend to migrate to the new name, or it will just confuse people.. Let's ensure `fetchzip` is well documented instead.
