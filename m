From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] substitute: Preserve newlines at the end of file
Date: Sun, 06 Apr 2014 08:20:14 +0000
Message-ID: <1982.c39661960@nixpkgs.nixlore.dev>
In-Reply-To: <1982@nixpkgs.nixlore.dev>
References: <1982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1982#issuecomment-39661960
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like the following feature: if no occurrence is found for one of the patterns, then fail. _(For explicitly supplied patterns, not for substituteAll; overridable by a flag.)_ I don't know if it's doable with the current bash implementation.
