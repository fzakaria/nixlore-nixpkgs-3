From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boost headers: not recognized as "system"
Date: Mon, 24 Oct 2016 19:45:21 +0000
Message-ID: <15931.c255844876@nixpkgs.nixlore.dev>
In-Reply-To: <15931@nixpkgs.nixlore.dev>
References: <15931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15931#issuecomment-255844876
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we add `#define __NIX_FILE__ "some/path"` into those headers, e.g. boost ones, such problem won't be possible. It's possible that the substitutions happen on more places (in the header) than it would be ideal, but that seems unlikely to cause real problems.
