From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add optional Jupyter kernelspec options from the spec
Date: Mon, 18 Feb 2019 09:01:37 +0000
Message-ID: <55989.c464644969@nixpkgs.nixlore.dev>
In-Reply-To: <55989@nixpkgs.nixlore.dev>
References: <55989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55989#issuecomment-464644969
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can be done in a cleaner way, by removing from `kernel` the non-standard arguments, and then adding the computed ones. The result of this can be passed on to `toJSON`.
