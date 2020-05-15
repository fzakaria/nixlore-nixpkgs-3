From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xdg-utils: Dont make lazy default on kde
Date: Fri, 15 May 2020 14:32:24 +0000
Message-ID: <87152.c629268567@nixpkgs.nixlore.dev>
In-Reply-To: <87152@nixpkgs.nixlore.dev>
References: <87152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87152#issuecomment-629268567
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you just fetch this patch using ``fetchpatch``? It looks like you can access the same content using https://gitlab.freedesktop.org/xdg/xdg-utils/-/merge_requests/25.patch (this could fail if you e.g. force-push that MR though...). Looks like this link could work. https://gitlab.freedesktop.org/xdg/xdg-utils/-/commit/6f2acdff42170204efc141179ef6b88cc70f41f6.patch
