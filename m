From: "dsyer" <dsyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Terminator is not rendering URLs with links
Date: Thu, 30 Apr 2020 10:25:03 +0000
Message-ID: <86049.c621747446@nixpkgs.nixlore.dev>
In-Reply-To: <86049@nixpkgs.nixlore.dev>
References: <86049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86049#issuecomment-621747446
X-GitHub-Login: dsyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another observation: if you have text that wraps over a line ending and you select it in terminator and paste, the line endings from the wraps are inserted, which corrupts the text and makes it kind of unusable. Again, this is the case in Ubuntu, but not in nixos (it works fine there).
