From: "Ambrevar" <Ambrevar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add the browser `next`
Date: Sat, 21 Sep 2019 06:25:22 +0000
Message-ID: <68453.c533772481@nixpkgs.nixlore.dev>
In-Reply-To: <68453@nixpkgs.nixlore.dev>
References: <68453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68453#issuecomment-533772481
X-GitHub-Login: Ambrevar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthuszagh 

Try running Next by exporting WEBKIT_FORCE_COMPOSITING_MODE=1 and the
WEBKIT_DISABLE_COMPOSITING_MODE=1 environment variables (separately).
