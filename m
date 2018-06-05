From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Do not kill udev during boot
Date: Tue, 05 Jun 2018 15:33:03 +0000
Message-ID: <41456.c394755235@nixpkgs.nixlore.dev>
In-Reply-To: <41456@nixpkgs.nixlore.dev>
References: <41456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41456#issuecomment-394755235
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any objections @edolstra @dezgeg? It's just a backport. @edolstra we'll probably also want to recreate the 18.03 AMIs after this (and make sure to turn on the ENA support flag)
