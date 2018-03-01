From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python.pkgs.numpy: update to 1.14.0
Date: Thu, 01 Mar 2018 13:59:09 +0000
Message-ID: <33559.c369599502@nixpkgs.nixlore.dev>
In-Reply-To: <33559@nixpkgs.nixlore.dev>
References: <33559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33559#issuecomment-369599502
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should we mark datashape as broken? The tests that fail look like they really shouldn't fail:
https://github.com/blaze/datashape/blob/6cef7af5abc8b7eef4867bb85eb03eb2cf28f83d/datashape/tests/test_user.py#L8-L16
