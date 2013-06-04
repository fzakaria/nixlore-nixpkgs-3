From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: add "/run/current-system/sw/bin" to the default search path returned by "getconf CS_PATH"
Date: Tue, 04 Jun 2013 10:51:45 +0000
Message-ID: <586.c18901814@nixpkgs.nixlore.dev>
In-Reply-To: <586@nixpkgs.nixlore.dev>
References: <586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586#issuecomment-18901814
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat How do you propose to do that? We don't have control over /run on non-NixOS systems.
