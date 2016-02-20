From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Idea: option to make pure wrappers
Date: Sat, 20 Feb 2016 07:25:27 +0000
Message-ID: <13130.c186533543@nixpkgs.nixlore.dev>
In-Reply-To: <13130@nixpkgs.nixlore.dev>
References: <13130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13130#issuecomment-186533543
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we don't want some variables passed, then why even define them? (I assume NixOS.)

I would think that the purpose of the default environment variables is for all programs to see them; or at least the programs that change their action based on them, but for others it doesn't matter, does it? It's certainly good to reduce their number, but it seems often one does implicitly assume they get passed.
