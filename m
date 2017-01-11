From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability Roundup 17
Date: Wed, 11 Jan 2017 12:00:46 +0000
Message-ID: <21803.c271851331@nixpkgs.nixlore.dev>
In-Reply-To: <21803@nixpkgs.nixlore.dev>
References: <21803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21803#issuecomment-271851331
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Already fixed irssi in the last roundup. Borgbackup was also fixed a while ago. :smiley: 

Additionally:
  * docker & runc (CVE-2016-9962)
    * cb07316773acc4f274c4bb3c3f03a67b11dfaa70
    * 260d97ca25819690ce87bc5af48ab6a4ae0e2e68
 * libgit2 (CVE-2016-10128, CVE-2016-10129, CVE-2016-10130, CVE-2017-5338,  CVE-2017-5339)
    * c03bc5721203d4952bc7c4b90efedeee4383780c
    * 3ecfab881946370a1c27fd17b9e55e27bca35d96
  * gnutls (CVE-2017-5334, CVE-2017-5335, CVE-2017-5336, CVE-2017-5337)
    * 0e963d2563de6311a829de63762bb8a9c4378050
    * 85ac7906661e42fb89e186f77fcf01a5c96586bd

Those have already been backported to 16.09.
