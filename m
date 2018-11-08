From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fprintd-enroll can't use fprintd.conf
Date: Thu, 08 Nov 2018 10:19:45 +0000
Message-ID: <49872.c436944829@nixpkgs.nixlore.dev>
In-Reply-To: <49872@nixpkgs.nixlore.dev>
References: <49872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49872#issuecomment-436944829
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The missing config shouldn't be a problem — it's only necessary for specifying alternative storage types, and if missing it will use the default settings. Do you have any problems other than this warning showing up?
