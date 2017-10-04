From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jq unable to load libonig.dylib
Date: Wed, 04 Oct 2017 16:59:43 +0000
Message-ID: <30070.c334221757@nixpkgs.nixlore.dev>
In-Reply-To: <30070@nixpkgs.nixlore.dev>
References: <30070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30070#issuecomment-334221757
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin Don't we have a setup-hook in the stdenv that's supposed to fix the install_name of dynamic libraries like this?
