From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can one control the encoding used by writeText ?
Date: Wed, 02 May 2018 07:58:25 +0000
Message-ID: <39847.c385895394@nixpkgs.nixlore.dev>
In-Reply-To: <39847@nixpkgs.nixlore.dev>
References: <39847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39847#issuecomment-385895394
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

is there any way to change the default then ? Is it influenced by some config locale ? unicode >> us-ascii.
Any suggestion for a "command-line utility to do the conversion" ?

@dezgeg are you suggesting to run '' cat $myString > .config/alot/config'' instead ? I would rather have writeText work but your suggestion might do the trick.
