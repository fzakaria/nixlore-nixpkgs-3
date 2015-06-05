From: "ktosiek" <ktosiek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X won't start with Nvidia or Nouveau drivers on GTX 860M
Date: Fri, 05 Jun 2015 08:48:02 +0000
Message-ID: <7696.c109205531@nixpkgs.nixlore.dev>
In-Reply-To: <7696@nixpkgs.nixlore.dev>
References: <7696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7696#issuecomment-109205531
X-GitHub-Login: ktosiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try running `sudo lspci -v` to see if your GPU is powered up, and if there's any kernel driver claiming it. If it's not powered up, you'll probably want to use bumblebee.
I don't have any nVidia GPUs around, so I can't check if the bumblebee stuff still works.
