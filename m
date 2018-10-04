From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lldb broken on macOS
Date: Thu, 04 Oct 2018 20:23:25 +0000
Message-ID: <47886.c427156553@nixpkgs.nixlore.dev>
In-Reply-To: <47886@nixpkgs.nixlore.dev>
References: <47886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47886#issuecomment-427156553
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very weird... It must have come in from a recent update. You can find libLLDB in the lldb derivation:

```
/nix/store/x786h56j2x0nzp95nx8jf55f2iai8jh0-lldb-5.0.2/lib/liblldb.5.0.2.dylib
```
