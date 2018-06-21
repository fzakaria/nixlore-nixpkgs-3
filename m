From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] udisks 2.1.6 -> 2.7.6
Date: Thu, 21 Jun 2018 08:48:43 +0000
Message-ID: <41723.c399025768@nixpkgs.nixlore.dev>
In-Reply-To: <41723@nixpkgs.nixlore.dev>
References: <41723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41723#issuecomment-399025768
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well the larger things here will likely be present on a desktop anyway, which brought me to why we actually enable `udisks2` service by default on _all_ systems 18a7ce76fcf.  Maybe we could reconsider this or add some light udisks version for headless machines.
