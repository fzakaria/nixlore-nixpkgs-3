From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] file: patch for CVE-2018-10360
Date: Wed, 01 Aug 2018 06:52:57 +0000
Message-ID: <43856.c409469137@nixpkgs.nixlore.dev>
In-Reply-To: <43856@nixpkgs.nixlore.dev>
References: <43856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43856#issuecomment-409469137
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps `staging-next` directly, unless it's being merged before catching a rebuild.  The change seems very unlikely to break anything.

I'm leaning to backport, actually.  The patch applies well to the 18.03 version.  I haven't studied the code, but the patched function hasn't changed recently at all...
