From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monero: fix rcp.restricted option
Date: Mon, 11 May 2020 10:58:26 +0000
Message-ID: <87593.c626631853@nixpkgs.nixlore.dev>
In-Reply-To: <87593@nixpkgs.nixlore.dev>
References: <87593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87593#issuecomment-626631853
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backported to:

20.03: 52c95faadfc
19.09: d858110e35b

Thankfully monerod fails if the option is invalid.
