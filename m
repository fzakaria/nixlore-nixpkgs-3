From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add webkitgtk-2.2.3
Date: Tue, 10 Dec 2013 12:02:43 +0000
Message-ID: <1332.c30219981@nixpkgs.nixlore.dev>
In-Reply-To: <1332@nixpkgs.nixlore.dev>
References: <1332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1332#issuecomment-30219981
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's changed a little:
- using an overridden harfbuzz (to use have icu support), and
- with parallel building enabled (succeeded for me in about six threads).
