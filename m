From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Where is the Cups Log FIle?
Date: Tue, 23 Nov 2021 09:24:33 +0000
Message-ID: <28440.c976322668@nixpkgs.nixlore.dev>
In-Reply-To: <28440@nixpkgs.nixlore.dev>
References: <28440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28440#issuecomment-976322668
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to print and store the output from cups

```
journalctl --follow --unit=cups | tee cups.log
```
