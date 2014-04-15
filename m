From: "alexanderkjeldaas" <alexanderkjeldaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] Preview: deterministic build
Date: Tue, 15 Apr 2014 14:06:40 +0000
Message-ID: <2281.c40485111@nixpkgs.nixlore.dev>
In-Reply-To: <2281@nixpkgs.nixlore.dev>
References: <2281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2281#issuecomment-40485111
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Known issues:
1. The inode changes done in perl seems to be buggy (boot problems), but they might not be needed.
2. Some patches are not required because of the gcc-wrapper and libfaketime features.
3. I'm not sure the overridden 'date' binary works correctly.
