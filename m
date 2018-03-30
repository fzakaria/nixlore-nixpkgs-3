From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `host` fails on 18.03
Date: Fri, 30 Mar 2018 19:20:16 +0000
Message-ID: <38072.c377601439@nixpkgs.nixlore.dev>
In-Reply-To: <38072@nixpkgs.nixlore.dev>
References: <38072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38072#issuecomment-377601439
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think there's much to do except to apply upstream patches for `host` (when available).  Most software should handle link-local addresses correctly.
