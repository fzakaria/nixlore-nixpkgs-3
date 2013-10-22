From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.redshift: New service
Date: Tue, 22 Oct 2013 08:44:29 +0000
Message-ID: <1106.c26786192@nixpkgs.nixlore.dev>
In-Reply-To: <1106@nixpkgs.nixlore.dev>
References: <1106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1106#issuecomment-26786192
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, this sounds like something that should not be implemented as a system-wide service, since it's user-specific.

Also, option descriptions should end with a ".".
