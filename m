From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 63: libvorbis-1.3.6: 1 advisory
Date: Thu, 12 Mar 2020 05:53:06 +0000
Message-ID: <57159.c598019209@nixpkgs.nixlore.dev>
In-Reply-To: <57159@nixpkgs.nixlore.dev>
References: <57159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57159#issuecomment-598019209
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is some CVE confusion: the patch for CVE-2017-14160 (already applied in nixpkgs) also fixes CVE-2018-10393. So, we're good, we just need to record that this CVE is not applicable any more.
