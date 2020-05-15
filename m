From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Deno: init at 1.0.0
Date: Fri, 15 May 2020 08:06:56 +0000
Message-ID: <87653.c629095031@nixpkgs.nixlore.dev>
In-Reply-To: <87653@nixpkgs.nixlore.dev>
References: <87653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87653#issuecomment-629095031
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No need to add `lib`, just use `stdenv.lib.optionals`
