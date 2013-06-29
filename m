From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: update to version 7.31.0
Date: Sat, 29 Jun 2013 09:31:33 +0000
Message-ID: <678.c20227066@nixpkgs.nixlore.dev>
In-Reply-To: <678@nixpkgs.nixlore.dev>
References: <678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/678#issuecomment-20227066
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried chrooted build of OpenJDK on a different machine and now I see it fails to find -ljvm. Now I remember and I'm almost sure the error was there _before_ curl update (which is only logical anyway).
