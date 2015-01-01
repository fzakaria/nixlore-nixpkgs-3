From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Vaapi update (libva+intel)
Date: Thu, 01 Jan 2015 09:03:07 +0000
Message-ID: <5502.c68482830@nixpkgs.nixlore.dev>
In-Reply-To: <5502@nixpkgs.nixlore.dev>
References: <5502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5502#issuecomment-68482830
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- 1.5.0 versions were released ~3 days ago, so we'd better update both directly to that one.  http://cgit.freedesktop.org/libva/tree/NEWS?h=v1.5-branch http://cgit.freedesktop.org/vaapi/intel-driver/tree/NEWS?h=v1.5-branch
- The news don't suggest to me any other necessity than updating version+hash, so if acceleration through VA still works for you, merging to master is safe. If build problems appear, we can deal with them afterwards (the rebuild factor isn't so high, mostly through ffmpeg).
- I myself don't have intel-capable HW (except for a 10-year-old notebook which I don't use anymore).
