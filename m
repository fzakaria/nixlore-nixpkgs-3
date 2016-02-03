From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/91] closure-size: Qt 5 and KDE 5
Date: Wed, 03 Feb 2016 16:19:42 +0000
Message-ID: <12740.c179320441@nixpkgs.nixlore.dev>
In-Reply-To: <12740@nixpkgs.nixlore.dev>
References: <12740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12740#issuecomment-179320441
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed. I read mainly the cmake and qtbase changes, and they do look good. My KDE 5 packages also seem to still work fine. The total space reduction in my case is small, probably because of various leaf packages still pulling the dev stuff in.
