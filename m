From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub module: efiInstallAsRemovable description wrap <para> in <note>
Date: Tue, 18 Apr 2017 16:30:19 +0000
Message-ID: <24987.c294901486@nixpkgs.nixlore.dev>
In-Reply-To: <24987@nixpkgs.nixlore.dev>
References: <24987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24987#issuecomment-294901486
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think any original issue exists.  I guess the comments are always wrapped by `<para>` `</para>` pairs.  In any case, we **do** validate the resulting XML, as that's what got broken.
