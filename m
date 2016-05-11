From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Complaints of name collisions when building openjdk
Date: Wed, 11 May 2016 13:05:53 +0000
Message-ID: <15253.c218453060@nixpkgs.nixlore.dev>
In-Reply-To: <15253@nixpkgs.nixlore.dev>
References: <15253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15253#issuecomment-218453060
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is just #1535 (again). Note that building java itself is fine; the collision is during environment creation.
