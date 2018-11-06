From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 51: openjpeg-2.3.0
Date: Tue, 06 Nov 2018 10:29:47 +0000
Message-ID: <49788.c436205483@nixpkgs.nixlore.dev>
In-Reply-To: <49788@nixpkgs.nixlore.dev>
References: <49788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49788#issuecomment-436205483
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar @rbvermaa I think it is a good idea to give @ckauhaus write access

On a more local note, I created «9.needs: upstream fix», but I guess in this case we are not going to try and influence the upstream, so «2.status: wait-for-upstream» fits better. It feels like «9.needs: upstream fix» fits when we actively negotiate with upstream or prepare a patch to propose or something like that.
