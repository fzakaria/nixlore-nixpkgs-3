From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ati_unfree: don't build with kernel 4.14
Date: Tue, 12 May 2020 16:27:37 +0000
Message-ID: <36802.c627451547@nixpkgs.nixlore.dev>
In-Reply-To: <36802@nixpkgs.nixlore.dev>
References: <36802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36802#issuecomment-627451547
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you could probably use https://github.com/timokau/nix-bisect to determine whether it was a kernel update or something else that caused that breakage.  my guess is you'll probably find a few new patches in arch or another upstream that just need to be pulled down and added to nixpkgs.
