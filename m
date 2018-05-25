From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: anki: "Segmentation fault: 11" on macOS
Date: Fri, 25 May 2018 04:21:28 +0000
Message-ID: <40956.c391936953@nixpkgs.nixlore.dev>
In-Reply-To: <40956@nixpkgs.nixlore.dev>
References: <40956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40956#issuecomment-391936953
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah try this:

```
rm -rf ~/Library/Application\ Support/Anki2
```
