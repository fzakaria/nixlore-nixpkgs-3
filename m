From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stage-1: fix hibernation
Date: Thu, 05 Mar 2015 14:59:13 +0000
Message-ID: <6675.c77378100@nixpkgs.nixlore.dev>
In-Reply-To: <6675@nixpkgs.nixlore.dev>
References: <6675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6675#issuecomment-77378100
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So this tries to fix the case of setting `boot.resumeDevice = "/dev/sda3";`, right?
