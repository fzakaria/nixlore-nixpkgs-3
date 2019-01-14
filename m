From: "eethann" <eethann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zoom is broken after update (channel 18.09 AND unstable)
Date: Mon, 14 Jan 2019 15:52:04 +0000
Message-ID: <52498.c454053828@nixpkgs.nixlore.dev>
In-Reply-To: <52498@nixpkgs.nixlore.dev>
References: <52498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52498#issuecomment-454053828
X-GitHub-Login: eethann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jameysharp's additions worked for me. Yay!

For cut-and-paste reference, here's the command I ran:
```
rm -rf ~/.cache/*qt* ~/.cache/zoom* ~/.cache/*qml*
```

Any sense on running this code on update?
