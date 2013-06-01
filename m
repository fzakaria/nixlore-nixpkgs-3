From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Improve Qt4 and update QtCreator
Date: Sat, 01 Jun 2013 06:57:04 +0000
Message-ID: <579.c18784766@nixpkgs.nixlore.dev>
In-Reply-To: <579@nixpkgs.nixlore.dev>
References: <579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579#issuecomment-18784766
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally I would make the "full qt" include all the features including "developer build". I suppose demos, docs and examples are mainly useful for developers ;-) Then we could simplify and just pass this one to qtcreator (and so have one less Qt variant).
