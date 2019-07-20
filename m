From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] unzip: CVE-2019-13232 (release-19.03)
Date: Sat, 20 Jul 2019 11:24:15 +0000
Message-ID: <64910.c513459495@nixpkgs.nixlore.dev>
In-Reply-To: <64910@nixpkgs.nixlore.dev>
References: <64910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64910#issuecomment-513459495
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For unzipping sources we could have an unpatched variant that's explicitly chosen in the problematic cases.  EDIT: but in general this CVE doesn't seem serious to me.
