From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gobjectIntrospection: fix build on darwin
Date: Thu, 15 Aug 2013 10:48:00 +0000
Message-ID: <832.c22696356@nixpkgs.nixlore.dev>
In-Reply-To: <832@nixpkgs.nixlore.dev>
References: <832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/832#issuecomment-22696356
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I probably introduced that on some merge conflict. It's sometimes easy to confuse removing a thing in master with introducing it on x-updates.

I modified the change (you can check the comment) and pushed it. Now it seems to build OK.
