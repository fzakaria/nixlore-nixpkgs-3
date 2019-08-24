From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Merge openssl 1.1 into staging
Date: Sat, 24 Aug 2019 07:40:55 +0000
Message-ID: <67375.c524529188@nixpkgs.nixlore.dev>
In-Reply-To: <67375@nixpkgs.nixlore.dev>
References: <67375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67375#issuecomment-524529188
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I haven't noticed this work.  I'm afraid I duplicated much of it now when merging master to staging-next in 2e6bf42a.

In my experience it's a bit better to merge like master <-> staging-next <-> staging and not the spiral-staircase master -> staging -> staging-next -> master.  (Well, for most/easy changes it doesn't matter how you do it.)
