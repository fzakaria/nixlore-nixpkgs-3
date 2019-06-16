From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: CVE-2019-5435
Date: Sun, 16 Jun 2019 16:07:16 +0000
Message-ID: <63203.c502464960@nixpkgs.nixlore.dev>
In-Reply-To: <63203@nixpkgs.nixlore.dev>
References: <63203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63203#issuecomment-502464960
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, hopefully it will last long enough.  The point of using `fetchpatch` is that from time to time the patches generated dynamically change in insignificant details.  (When they upgrade git or something.)
