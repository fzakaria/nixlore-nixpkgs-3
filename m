From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Improve Qt4 and update QtCreator
Date: Sat, 01 Jun 2013 07:01:55 +0000
Message-ID: <579.c18784808@nixpkgs.nixlore.dev>
In-Reply-To: <579@nixpkgs.nixlore.dev>
References: <579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579#issuecomment-18784808
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW (a separate issue), It seems like the expression was always intended to use GStreamer, but it does **not** detect it. Maybe you know more about this, so you can resolve it easily. I found this when working on the gstreamer-1.0 branch, which qt48 seems not to support... and I noticed the support is broken already in master.
