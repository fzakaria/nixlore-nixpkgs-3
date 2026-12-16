From: "flaviut" <flaviut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jimtcl: fix pkg-config detection when cross-compiling
Date: Wed, 16 Dec 2026 18:34:09 +0000
Message-ID: <572641.c7781533585@nixpkgs.nixlore.dev>
In-Reply-To: <572641@nixpkgs.nixlore.dev>
References: <572641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572641#issuecomment-7781533585
X-GitHub-Login: flaviut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream ended up proposing https://github.com/msteveb/autosetup/pull/89 which is bit of a larger change and doesn't solve this issue. I would like to merge this in even before an upstream fix since it is a simple and clear patch.
