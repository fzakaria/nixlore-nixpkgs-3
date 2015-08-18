From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Move licenseAllowed check into the builder attribute (fixes #7541)
Date: Tue, 18 Aug 2015 08:29:32 +0000
Message-ID: <9305.c132119307@nixpkgs.nixlore.dev>
In-Reply-To: <9305@nixpkgs.nixlore.dev>
References: <9305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9305#issuecomment-132119307
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes sense to me. This makes it possible to override a drv despite license restrictions, it's more lazy. :+1: cc @edolstra
