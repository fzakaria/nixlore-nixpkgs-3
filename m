From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Found build-fail in new tex infrastructure
Date: Fri, 08 Jan 2016 12:25:47 +0000
Message-ID: <12234.c169984819@nixpkgs.nixlore.dev>
In-Reply-To: <12234@nixpkgs.nixlore.dev>
References: <12234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12234#issuecomment-169984819
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to include some `scheme-basic` or similar; otherwise you will be missing critical stuff (such as texmf/web2c).
