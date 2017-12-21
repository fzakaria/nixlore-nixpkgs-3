From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bootstrap-tools needs to be updated
Date: Thu, 21 Dec 2017 23:07:58 +0000
Message-ID: <32782.c353480345@nixpkgs.nixlore.dev>
In-Reply-To: <32782@nixpkgs.nixlore.dev>
References: <32782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32782#issuecomment-353480345
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, bootstrap currently surely contains glibc < 2.26, so that one should work, and the only problem would be to update it to >= 2.26 _without_ that patch.
