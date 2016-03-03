From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove which -> type -P bash alias.
Date: Thu, 03 Mar 2016 17:27:03 +0000
Message-ID: <13649.c191872688@nixpkgs.nixlore.dev>
In-Reply-To: <13649@nixpkgs.nixlore.dev>
References: <13649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13649#issuecomment-191872688
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree, the alternative would be to create a binary that calls `type -P`, but really `which` is just so small. Thanks!
