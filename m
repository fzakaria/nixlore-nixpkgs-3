From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP fwupd: 1.0.5 -> 1.1.0
Date: Sat, 02 Jun 2018 17:11:09 +0000
Message-ID: <39792.c394102428@nixpkgs.nixlore.dev>
In-Reply-To: <39792@nixpkgs.nixlore.dev>
References: <39792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39792#issuecomment-394102428
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In principle that would work (although I'd prefere to add the /tmp/os-release path to the list).

This would expose the os-release parser to a potential attacker with arbitrary rights on a  misconfigured system without the file in the default location. I'm not sure how much that would be an issue.
