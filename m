From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactor Pharo to allow co-installation of VMs
Date: Mon, 18 Jan 2016 07:44:41 +0000
Message-ID: <12425.c172453254@nixpkgs.nixlore.dev>
In-Reply-To: <12425@nixpkgs.nixlore.dev>
References: <12425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12425#issuecomment-172453254
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I get the same error that travis reports. Could you check this again?

See https://github.com/NixOS/nixpkgs/commit/0b4c7d42#commitcomment-15500534

It works fine for you because the URL isn't tried again, as you already have something with the correct output hash.
