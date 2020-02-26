From: "LEXUGE" <LEXUGE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] smartdns: init at 30
Date: Wed, 26 Feb 2020 00:54:41 +0000
Message-ID: <80931.c591176250@nixpkgs.nixlore.dev>
In-Reply-To: <80931@nixpkgs.nixlore.dev>
References: <80931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80931#issuecomment-591176250
X-GitHub-Login: LEXUGE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar I think `patchFlag` is OK since upstream may fix this issue after one or two releases. So this temporary solution is acceptable because the situation would not hold long. Now, the patch format, as I said, prevents me from getting around flag because of the `.old` and `.new` format. So I think we should keep it temporarily.
