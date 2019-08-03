From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sage: add patch to debug transient issue
Date: Sat, 03 Aug 2019 19:30:31 +0000
Message-ID: <65802.c517949018@nixpkgs.nixlore.dev>
In-Reply-To: <65802@nixpkgs.nixlore.dev>
References: <65802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65802#issuecomment-517949018
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[hs_err_pid10643.log](https://github.com/NixOS/nixpkgs/files/3464230/hs_err_pid10643.log)   EDIT: I have basically no Java knowledge, so perhaps we'd need someone like that, possibly through upstream sage.  From the log it seems very likely that `CompressedOops` is involved, though.
