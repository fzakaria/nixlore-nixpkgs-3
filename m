From: "mrVanDalo" <mrVanDalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bitwig-studio1 is crashing since 18.09
Date: Tue, 13 Nov 2018 01:57:34 +0000
Message-ID: <49530.c438100644@nixpkgs.nixlore.dev>
In-Reply-To: <49530@nixpkgs.nixlore.dev>
References: <49530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49530#issuecomment-438100644
X-GitHub-Login: mrVanDalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the problem 
```
# Problematic frame:
# C  [libxkbcommon.so+0x2bdf0]  xkb_state_key_get_level+0x60
```
I will try to downgrade libxkbcommon.so hope this helps
