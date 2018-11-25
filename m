From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mutt/neomutt: work around S/MIME issues with `application/pgp-encrypted`
Date: Sun, 25 Nov 2018 21:25:49 +0000
Message-ID: <50927.c441474871@nixpkgs.nixlore.dev>
In-Reply-To: <50927@nixpkgs.nixlore.dev>
References: <50927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50927#issuecomment-441474871
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@c0bw3b I updated the `neomutt` expression which now simply replaces `mime-types` with `mailcap` and confirmed that this works. Thanks a lot for bringing this up!
