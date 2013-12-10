From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nm-applet doesn't run due to missing schema
Date: Tue, 10 Dec 2013 22:03:10 +0000
Message-ID: <1355.c30272794@nixpkgs.nixlore.dev>
In-Reply-To: <1355@nixpkgs.nixlore.dev>
References: <1355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1355#issuecomment-30272794
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately the schemas problem needs to be addressed per-package (we can't have one global directory containing all schemas in the system).

I don't understand this case, as everything seems fine. The schemas are in `$out`, they are compiled, and `nm-applet` is wrapped to have them in search path.
