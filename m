From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix build of 3 perl packages with ld-is-cc-hook
Date: Tue, 19 Dec 2017 09:07:24 +0000
Message-ID: <32830.c352682176@nixpkgs.nixlore.dev>
In-Reply-To: <32830@nixpkgs.nixlore.dev>
References: <32830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32830#issuecomment-352682176
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just wonder if there are (many) cases where `LD=$CC` could be harmful and if it might be a good default.
