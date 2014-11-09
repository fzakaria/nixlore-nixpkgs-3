From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Bump poppler to 0.28.1 & remove outdated patches.
Date: Sun, 09 Nov 2014 08:19:24 +0000
Message-ID: <4892.c62295722@nixpkgs.nixlore.dev>
In-Reply-To: <4892@nixpkgs.nixlore.dev>
References: <4892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4892#issuecomment-62295722
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I very much doubt that the need for the patches has changed. Their purpose is to have subpixel rendering with Qt+poppler, as explained on https://github.com/giddie/poppler-qt4-cairo-backend.

It's likely that they don't apply ATM, as they were last updated around a month ago. They always lag a bit, but only a few weeks IIRC.
