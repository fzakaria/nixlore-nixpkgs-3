From: "janat08" <janat08@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodejs missing icu- internalization
Date: Sun, 02 Jun 2019 01:24:52 +0000
Message-ID: <62365.c497990328@nixpkgs.nixlore.dev>
In-Reply-To: <62365@nixpkgs.nixlore.dev>
References: <62365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62365#issuecomment-497990328
X-GitHub-Login: janat08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There're apparently versions of ICU, with required versions for node. I think it might be ideal to just pass the option that the full ICU version be bundled, instead of system one.
