From: "3noch" <3noch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Updating GRUB menu [?] takes far longer on 17.09ish (on EC2) than I remember
Date: Tue, 14 Mar 2017 05:21:03 +0000
Message-ID: <23878.c286325046@nixpkgs.nixlore.dev>
In-Reply-To: <23878@nixpkgs.nixlore.dev>
References: <23878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23878#issuecomment-286325046
X-GitHub-Login: 3noch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Completely random idea, but on first setup the new dhparams module will easily pin your server's CPU for a long time (5-10 minutes on small instances) without any warning. Are you using it?
