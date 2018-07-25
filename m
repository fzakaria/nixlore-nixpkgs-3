From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyserial: fix build on Darwin
Date: Wed, 25 Jul 2018 18:26:21 +0000
Message-ID: <44073.c407850726@nixpkgs.nixlore.dev>
In-Reply-To: <44073@nixpkgs.nixlore.dev>
References: <44073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44073#issuecomment-407850726
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Didn't even think to check but yeah, only the doCheck portion is necessary. Should be pushed now!
