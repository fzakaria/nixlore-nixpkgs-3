From: "joelmo" <joelmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmpi: fix libtool issue #18147 by stripping libtool *.la files
Date: Wed, 31 Aug 2016 13:35:50 +0000
Message-ID: <18148.c243765675@nixpkgs.nixlore.dev>
In-Reply-To: <18148@nixpkgs.nixlore.dev>
References: <18148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18148#issuecomment-243765675
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rpy2 breaks because of this?
Is there a fix for packages that use libtools .la files? I have not checked if that is required for rpy2, I don't use that package you are free to disable it for the moment.
