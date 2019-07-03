From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sudo: set secure_path with root-installed software only
Date: Wed, 03 Jul 2019 21:30:44 +0000
Message-ID: <64209.c508261957@nixpkgs.nixlore.dev>
In-Reply-To: <64209@nixpkgs.nixlore.dev>
References: <64209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64209#issuecomment-508261957
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One way to easily preserve the UX and improve automated script security is to make wheel an exempt group.
