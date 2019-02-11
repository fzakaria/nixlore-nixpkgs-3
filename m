From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] lxqt: 0.13.0 -> 0.14.0
Date: Mon, 11 Feb 2019 10:12:44 +0000
Message-ID: <55365.c462275265@nixpkgs.nixlore.dev>
In-Reply-To: <55365@nixpkgs.nixlore.dev>
References: <55365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55365#issuecomment-462275265
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I saw in a few expressions that `patchPhase` was used directly and should be using `postPatch`.
This can be a problem as it will prevent you from adding any patches.

Fixed.
