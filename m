From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: fix regression in NixOS after update to 11.2
Date: Thu, 21 Feb 2019 17:33:00 +0000
Message-ID: <56146.c466091522@nixpkgs.nixlore.dev>
In-Reply-To: <56146@nixpkgs.nixlore.dev>
References: <56146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56146#issuecomment-466091522
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danbst Yes, that's right, because it tries to update all instances of the old version to the new one.
