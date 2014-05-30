From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plans for a JEOS for NixOS
Date: Fri, 30 May 2014 11:27:35 +0000
Message-ID: <2792.c44640865@nixpkgs.nixlore.dev>
In-Reply-To: <2792@nixpkgs.nixlore.dev>
References: <2792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2792#issuecomment-44640865
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Size will drop a lot after we integrate work started in the multiple-output branch. Stuff that isn't needed for running will be split into a separate store path, similarly to other distros having separate -dev package variant. The plans were to have that before 14.10, but AFAIK there's no idea about the amount of fixups required.
