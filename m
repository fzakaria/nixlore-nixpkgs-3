From: "kylesferrazza" <kylesferrazza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Could the default hash value of `fetchGit` be something of the correct length?
Date: Wed, 08 Apr 2020 05:11:08 +0000
Message-ID: <84625.c610754695@nixpkgs.nixlore.dev>
In-Reply-To: <84625@nixpkgs.nixlore.dev>
References: <84625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84625#issuecomment-610754695
X-GitHub-Login: kylesferrazza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  "what if a file has a 000..000 hash?"

Seems like this could easily be avoided by changing the error message for a blank string to output the correct hash instead of relying on filling in zeroes to get to the error message.
