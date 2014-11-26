From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontconfig: don't enable Infinality unconditionally
Date: Wed, 26 Nov 2014 20:58:50 +0000
Message-ID: <5140.c64709677@nixpkgs.nixlore.dev>
In-Reply-To: <5140@nixpkgs.nixlore.dev>
References: <5140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5140#issuecomment-64709677
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, just noticed that if we want to use the bohoomil patches, that set actually _does_ patch fontconfig itself. Gah! The old Infinality patches were just extra config files. Not sure what we should do here.
