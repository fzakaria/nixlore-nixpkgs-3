From: "concatime" <concatime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Meltdown and Spectre patches for NixOS
Date: Wed, 10 Jan 2018 04:58:23 +0000
Message-ID: <33414.c356500084@nixpkgs.nixlore.dev>
In-Reply-To: <33414@nixpkgs.nixlore.dev>
References: <33414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33414#issuecomment-356500084
X-GitHub-Login: concatime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz Intel released the microcode. Take a look at https://downloadcenter.intel.com/download/27431/Linux-Processor-Microcode-Data-File.
I tried to apply manually, and realised that there is not `/lib/firmware`… lol
