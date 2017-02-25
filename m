From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: initrd lacks crypto module?
Date: Sat, 25 Feb 2017 11:32:41 +0000
Message-ID: <23166.c282478251@nixpkgs.nixlore.dev>
In-Reply-To: <23166@nixpkgs.nixlore.dev>
References: <23166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23166#issuecomment-282478251
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The kernel absolutely is loaded at that point, though. The kernel is the thing that mounts the intrd.
