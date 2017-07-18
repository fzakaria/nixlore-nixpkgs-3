From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pango: temp fix for font size on Retina displays
Date: Tue, 18 Jul 2017 06:41:58 +0000
Message-ID: <27392.c315972646@nixpkgs.nixlore.dev>
In-Reply-To: <27392@nixpkgs.nixlore.dev>
References: <27392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27392#issuecomment-315972646
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you download the patch using e.g., `fetchpatch` instead of copying it into nixpkgs? Thanks.

BTW, pango-1.40.7 is out, but it does not seem to address this issue.
