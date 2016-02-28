From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: system.copySystemConfiguration = true; is broken
Date: Sun, 28 Feb 2016 08:25:05 +0000
Message-ID: <7974.c189818904@nixpkgs.nixlore.dev>
In-Reply-To: <7974@nixpkgs.nixlore.dev>
References: <7974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7974#issuecomment-189818904
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not fixed, still the same problem. The file needs to be accessed during evaluation time already, not so late as build-time.
