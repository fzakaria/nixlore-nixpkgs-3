From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nixos/sshd: disable openFirewall by default
Date: Sat, 11 Jan 2020 21:15:13 +0000
Message-ID: <75454.c573355061@nixpkgs.nixlore.dev>
In-Reply-To: <75454@nixpkgs.nixlore.dev>
References: <75454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75454#issuecomment-573355061
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As discussed a number of times in the past this is on purpose. Some suggestions about throwing a warning seem like a good idea. Maybe **forcing** users to choose a value for `ssh` only is an acceptable solution?

What do you think @edolstra?
