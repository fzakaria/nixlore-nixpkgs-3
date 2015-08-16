From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Better xdg_utils
Date: Sun, 16 Aug 2015 18:04:16 +0000
Message-ID: <9282.c131597053@nixpkgs.nixlore.dev>
In-Reply-To: <9282@nixpkgs.nixlore.dev>
References: <9282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9282#issuecomment-131597053
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, the .desktop with xdg-open is basically useless to my knowledge, not only it may even end up in a circular dependency.

mime apps are recognized using the .desktop content, xdg uses the mime to open the document using that .desktop. So, it's xdg-open that uses the .desktop somehow, doesn't make sense to set xdg-open as Exec of a desktop file.

Do you have any example in any other distro/app that sets xdg-open as Exec of any .desktop?
