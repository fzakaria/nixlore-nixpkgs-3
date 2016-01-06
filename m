From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: drop LD_LIBRARY_PATH for opengl programs
Date: Wed, 06 Jan 2016 23:41:34 +0000
Message-ID: <11434.c169498871@nixpkgs.nixlore.dev>
In-Reply-To: <11434@nixpkgs.nixlore.dev>
References: <11434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11434#issuecomment-169498871
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closely related: there might be a change how libGL implementations are switched. https://github.com/NVIDIA/libglvnd So far only nvidia is known to use that interface, but it's well possible the other major players will jump in soon.
