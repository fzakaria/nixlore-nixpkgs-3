From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunar: improvements
Date: Mon, 16 Nov 2015 14:17:13 +0000
Message-ID: <10306.c157043704@nixpkgs.nixlore.dev>
In-Reply-To: <10306@nixpkgs.nixlore.dev>
References: <10306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10306#issuecomment-157043704
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Surely thunar doesn't depend on its plugins. There should be a wrapper (separately built) that takes thunar and a list of plugins.
