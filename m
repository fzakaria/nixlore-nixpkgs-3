From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wpa_cli does not work out of the box with live CDs
Date: Mon, 27 Oct 2014 19:57:25 +0000
Message-ID: <1204.c60658726@nixpkgs.nixlore.dev>
In-Reply-To: <1204@nixpkgs.nixlore.dev>
References: <1204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1204#issuecomment-60658726
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this is just wontfix. Even with global control interface, wpa_cli stil needs -g to be passed from command line. Unless we wrap wpa_cli in systemPackages, running wpa_supplicant with -g doesn't save much.
