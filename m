From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ec2 tools cannot be installed
Date: Tue, 19 Jan 2016 13:15:49 +0000
Message-ID: <12466.c172848976@nixpkgs.nixlore.dev>
In-Reply-To: <12466@nixpkgs.nixlore.dev>
References: <12466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12466#issuecomment-172848976
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, yes, `license = stdenv.lib.licenses.amazonsl;` which is unfree.
