From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] samba: 4.3.1 -> 4.3.6 for CVE-2015-7560 CVE-2016-0771
Date: Mon, 14 Mar 2016 17:26:59 +0000
Message-ID: <13919.c196423088@nixpkgs.nixlore.dev>
In-Reply-To: <13919@nixpkgs.nixlore.dev>
References: <13919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13919#issuecomment-196423088
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failure is because it depends on `ldb` and we have an older vulnerable version which it refuses to use. (EDITed to clear up my meaning)
