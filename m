From: "jagajaga" <jagajaga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unifi:Update download location
Date: Fri, 11 Dec 2015 18:22:12 +0000
Message-ID: <11621.c164008989@nixpkgs.nixlore.dev>
In-Reply-To: <11621@nixpkgs.nixlore.dev>
References: <11621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11621#issuecomment-164008989
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to do
```
git rebase -i HEAD~1
# do reword there
git push --force <your remote> <your branch>
```
