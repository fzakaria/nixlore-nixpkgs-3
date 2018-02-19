From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: don't remove luatex from packages that require it.
Date: Mon, 19 Feb 2018 18:38:00 +0000
Message-ID: <33698.c366773923@nixpkgs.nixlore.dev>
In-Reply-To: <33698@nixpkgs.nixlore.dev>
References: <33698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33698#issuecomment-366773923
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, there are smaller (not gigabytes) compiled "parts" of packages that are added, and those do have dependencies on non-tex packages.
