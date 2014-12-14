From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Change default timezone to UTC.
Date: Sun, 14 Dec 2014 22:32:45 +0000
Message-ID: <5332.c66933249@nixpkgs.nixlore.dev>
In-Reply-To: <5332@nixpkgs.nixlore.dev>
References: <5332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5332#issuecomment-66933249
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we do this, it should be documented in the release notes. However, I don't think a `UTC` default is useful for many people (since there are not many places using UTC without DST).
