From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Wed, 07 Nov 2018 20:12:22 +0000
Message-ID: <48637.c436761374@nixpkgs.nixlore.dev>
In-Reply-To: <48637@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#issuecomment-436761374
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Maybe a warning for this in the release note also would be helpful?

Yes, would be good to document it. Maybe we can figure out what directories to delete and provide a one-liner.

Here are the directories that are created after a reboot (after i deleted them): https://gist.github.com/davidak/6abdfd9b04536148ac7dc0e57266b7a9

Maybe it's enough to just delete every plank directory to fix plank related issues?
