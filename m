From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Incorrect Home Directory Permissions
Date: Fri, 05 Jun 2020 06:23:18 +0000
Message-ID: <10888.c639283965@nixpkgs.nixlore.dev>
In-Reply-To: <10888@nixpkgs.nixlore.dev>
References: <10888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10888#issuecomment-639283965
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please use tmpfiles rules to manually fix this usecase: https://github.com/NixOS/nixpkgs/pull/50857#issuecomment-440728087
This is a special case and I don't see a good generic default.
