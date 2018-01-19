From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability Roundup 33 (master)
Date: Fri, 19 Jan 2018 20:46:08 +0000
Message-ID: <34054.c359084254@nixpkgs.nixlore.dev>
In-Reply-To: <34054@nixpkgs.nixlore.dev>
References: <34054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34054#issuecomment-359084254
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`exiv2`: https://github.com/D4N/exiv2/commit/0f832ace7216771624cceaa358c28e7feb02bd73 fixes `CVE-2018-4868`
`CVE-2017-18005` is https://github.com/Exiv2/exiv2/issues/168 with a stalled fix in https://github.com/Exiv2/exiv2/pull/199 (from a collaborator)

Debian only has 0.26 in experimental
