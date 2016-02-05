From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rkt 0.15.0 -> 1.0.0 + trousers
Date: Fri, 05 Feb 2016 19:10:33 +0000
Message-ID: <12831.c180505445@nixpkgs.nixlore.dev>
In-Reply-To: <12831@nixpkgs.nixlore.dev>
References: <12831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12831#issuecomment-180505445
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@colemickens this shouldn't have bumped the PXE image. See https://github.com/coreos/rkt/blob/v1.0.0/stage1/usr_from_coreos/coreos-common.mk for the version information.
