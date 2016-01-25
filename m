From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix set-source-date-epoch-to-latest
Date: Mon, 25 Jan 2016 09:28:31 +0000
Message-ID: <12602.c174447094@nixpkgs.nixlore.dev>
In-Reply-To: <12602@nixpkgs.nixlore.dev>
References: <12602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12602#issuecomment-174447094
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we actually need a warning? I guess we can just return if `sourceRoot` is not set?
