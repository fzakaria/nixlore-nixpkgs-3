From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Use mktemp to create temporary files to hold ssh host keys and authorized keys
Date: Tue, 10 Mar 2015 13:35:07 +0000
Message-ID: <6732.c78053182@nixpkgs.nixlore.dev>
In-Reply-To: <6732@nixpkgs.nixlore.dev>
References: <6732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6732#issuecomment-78053182
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Someone could monitor `/tmp` and get access to root keys
