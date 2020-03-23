From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove manual service
Date: Mon, 23 Mar 2020 09:38:50 +0000
Message-ID: <83199.c602484826@nixpkgs.nixlore.dev>
In-Reply-To: <83199@nixpkgs.nixlore.dev>
References: <83199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83199#issuecomment-602484826
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds good to me in principle.  Let's add `mkRemovedOptionModule` I guess?  I certainly assume porting to 20.03; I'm not sure about 19.09.
