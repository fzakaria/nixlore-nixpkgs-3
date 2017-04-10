From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openblas: disable static libs
Date: Mon, 10 Apr 2017 14:12:14 +0000
Message-ID: <22726.c292961333@nixpkgs.nixlore.dev>
In-Reply-To: <22726@nixpkgs.nixlore.dev>
References: <22726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22726#issuecomment-292961333
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

None of the packages I tested failed because of missing static libs. Its definitely possible someone needs them, in which case we might opt for building them again, but until then let's enjoy the smaller closure size.
