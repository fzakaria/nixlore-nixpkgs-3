From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Networking support in initrd
Date: Mon, 08 Dec 2014 17:53:14 +0000
Message-ID: <5265.c66155902@nixpkgs.nixlore.dev>
In-Reply-To: <5265@nixpkgs.nixlore.dev>
References: <5265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5265#issuecomment-66155902
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you are probably missing some networking udev rules rather than the whole systemd. I.e. something that you can do without systemd for sure.
