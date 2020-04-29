From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bcachefs-tools fails to build
Date: Wed, 29 Apr 2020 03:31:17 +0000
Message-ID: <86252.c620971330@nixpkgs.nixlore.dev>
In-Reply-To: <86252@nixpkgs.nixlore.dev>
References: <86252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86252#issuecomment-620971330
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you are getting some EOF or NUL errors, I have no idea what causes that but it seems that will eventually resolve by itself.

Otherwise, I can't replicate any build errors on b7f80f00effeae03c01412b7fb7db0776723b035.
