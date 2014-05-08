From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Bump taskwarrior to 2.3.0
Date: Thu, 08 May 2014 21:16:14 +0000
Message-ID: <2567.c42607332@nixpkgs.nixlore.dev>
In-Reply-To: <2567@nixpkgs.nixlore.dev>
References: <2567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2567#issuecomment-42607332
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You forgot to add libuuid to function parameters. It does build with it, so I guess you just forgot to add the change into the commit.
