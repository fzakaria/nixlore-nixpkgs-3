From: "NorfairKing" <NorfairKing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Could the default hash value of `fetchGit` be something of the correct length?
Date: Wed, 08 Apr 2020 08:15:20 +0000
Message-ID: <84625.c610819246@nixpkgs.nixlore.dev>
In-Reply-To: <84625@nixpkgs.nixlore.dev>
References: <84625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84625#issuecomment-610819246
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems like this could easily be avoided by changing the error message for a blank string to output the correct hash instead of relying on filling in zeroes to get to the error message.

Absolutely! That's even better.
