From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enforce no ":" in "hashedPassword" (perhaps a check)
Date: Mon, 31 Dec 2018 16:19:02 +0000
Message-ID: <12008.c450664196@nixpkgs.nixlore.dev>
In-Reply-To: <12008@nixpkgs.nixlore.dev>
References: <12008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12008#issuecomment-450664196
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This command should validate hashes: `python -c 'import crypt; print(crypt.crypt("test", "<hash>") is not None)'`. I'm not sure how to implement it though.
