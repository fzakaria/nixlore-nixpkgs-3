From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc update problem
Date: Thu, 03 Mar 2016 09:59:15 +0000
Message-ID: <13629.c191689374@nixpkgs.nixlore.dev>
In-Reply-To: <13629@nixpkgs.nixlore.dev>
References: <13629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13629#issuecomment-191689374
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's just failing to create (correct new) bootstrap tools. We could make the channel not depend on that in the meantime.
