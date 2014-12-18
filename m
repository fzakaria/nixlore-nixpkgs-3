From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs24Packages.haskellMode update to use fetchurl
Date: Thu, 18 Dec 2014 10:20:28 +0000
Message-ID: <5382.c67466705@nixpkgs.nixlore.dev>
In-Reply-To: <5382@nixpkgs.nixlore.dev>
References: <5382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5382#issuecomment-67466705
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using fetchurl on GitHub zipfiles is not recommended because those zipfiles can change. It's better to use fetchFromGitHub.
