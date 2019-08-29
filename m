From: "imuli" <imuli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networking: set broadcast address
Date: Thu, 29 Aug 2019 01:59:42 +0000
Message-ID: <45003.c525989543@nixpkgs.nixlore.dev>
In-Reply-To: <45003@nixpkgs.nixlore.dev>
References: <45003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45003#issuecomment-525989543
X-GitHub-Login: imuli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have not tested this post conflict-resolution, though if I understand the change of `forEach = flip map` correctly it should work.
