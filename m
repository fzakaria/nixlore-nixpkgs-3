From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] modularity: Document the ability to use non-files in imports
Date: Wed, 28 Nov 2018 13:27:40 +0000
Message-ID: <50503.c442446215@nixpkgs.nixlore.dev>
In-Reply-To: <50503@nixpkgs.nixlore.dev>
References: <50503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50503#issuecomment-442446215
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a bad idea to document, because you lose source tracking at errors. Your errors with not include in what line the error happened and it's going to be very painful to debug.
