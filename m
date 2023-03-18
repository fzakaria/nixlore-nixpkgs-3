From: "alphabet5" <alphabet5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Application launcher menu is not updated
Date: Sat, 18 Mar 2023 20:30:23 +0000
Message-ID: <20776.c1474984986@nixpkgs.nixlore.dev>
In-Reply-To: <20776@nixpkgs.nixlore.dev>
References: <20776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20776#issuecomment-1474984986
X-GitHub-Login: alphabet5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was still an issue with a fresh NixOSinstall last week.  Running this worked though.

```
rm ~/.cache/ksycoca5_* -rf
kbuildsycoca5
```
