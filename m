From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] chromium: 66.0.3359.181 -> 67.0.3396.62
Date: Thu, 31 May 2018 10:08:32 +0000
Message-ID: <41291.c393482814@nixpkgs.nixlore.dev>
In-Reply-To: <41291@nixpkgs.nixlore.dev>
References: <41291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41291#issuecomment-393482814
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it intentional that plugin directory for NaCl doesn't fall back to general plugin directory?

I have no idea, I didn't touch the logic there.

> (also — just for information — what CPUs does your «tested on NixOS» cover?)

Sadly only Intel amd64. I don't have means to run it on anything else right now.
