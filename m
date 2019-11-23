From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [r19.09] qt512.qtbase: add patch for CVE-2019-18281
Date: Sat, 23 Nov 2019 16:27:11 +0000
Message-ID: <73805.c557811911@nixpkgs.nixlore.dev>
In-Reply-To: <73805@nixpkgs.nixlore.dev>
References: <73805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73805#issuecomment-557811911
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM. But would it maybe make sense to bump the version to 5.12.5 instead? The patch releases should be quite compatible and might fix some other minor issues (we already have that on master b3594de31f61aac9c949e764cb9d3b59613050dd) and for 5.11 this was addressed via bumping the version too (2f5d37b77bf39ee22658e65cb748c786a1b6ee2b).
