From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zoneminder: init at 1.32.3 and add NixOS module
Date: Mon, 07 Jan 2019 04:04:48 +0000
Message-ID: <53495.c451816095@nixpkgs.nixlore.dev>
In-Reply-To: <53495@nixpkgs.nixlore.dev>
References: <53495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53495#issuecomment-451816095
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>   Maybe remove -T and

I thought taint mode was highly recommended for perl programs and since that's what upstream uses, I'm hesitant to go that route.
