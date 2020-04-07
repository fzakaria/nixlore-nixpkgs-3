From: "NorfairKing" <NorfairKing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Could the default hash value of `fetchGit` be something of the correct length?
Date: Tue, 07 Apr 2020 22:14:14 +0000
Message-ID: <84625.c610646592@nixpkgs.nixlore.dev>
In-Reply-To: <84625@nixpkgs.nixlore.dev>
References: <84625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84625#issuecomment-610646592
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default hash value is `""` instead of `"000000000000....00"` with the correct amount of zeroes. As a result the error message doesn't show the right hash and instead just says that the hash is of an incorrect length.
