From: "Ptival" <Ptival@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "bad substitution" error on darwin
Date: Tue, 22 Oct 2019 15:43:14 +0000
Message-ID: <71625.c545025633@nixpkgs.nixlore.dev>
In-Reply-To: <71625@nixpkgs.nixlore.dev>
References: <71625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71625#issuecomment-545025633
X-GitHub-Login: Ptival
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. I personally solved it by:
```
brew update
brew install bash
```
Which installed an ambient bash v5.0.

Feel free to close this if you think you're done tracking this concern.
