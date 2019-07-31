From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Increase the system user id range
Date: Wed, 31 Jul 2019 23:56:39 +0000
Message-ID: <65698.c517065158@nixpkgs.nixlore.dev>
In-Reply-To: <65698@nixpkgs.nixlore.dev>
References: <65698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65698#issuecomment-517065158
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it possible and/or are there plans to unassign the existing ~300 IDs, moving them to either `isSystemUser` or `DynamicUser`? (assuming that the fact they already exist in passwd/uid-map/whatever means they can just remain as-is on existing systems)
