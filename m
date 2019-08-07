From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: don't bundle prebuilt docker images
Date: Wed, 07 Aug 2019 11:01:28 +0000
Message-ID: <66225.c519048912@nixpkgs.nixlore.dev>
In-Reply-To: <66225@nixpkgs.nixlore.dev>
References: <66225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66225#issuecomment-519048912
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The bundeled images are no longer compiled into the binary.

Does it mean that those files aren't looked up anymore by the binary?

Since the images are going to be downloaded anyways it doesn't really reduce the disk requirements on the system.
