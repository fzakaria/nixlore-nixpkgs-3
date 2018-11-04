From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Implement rfc0035: default `name` from `pname`
Date: Sun, 04 Nov 2018 07:50:53 +0000
Message-ID: <49398.c435649604@nixpkgs.nixlore.dev>
In-Reply-To: <49398@nixpkgs.nixlore.dev>
References: <49398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49398#issuecomment-435649604
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So far, I have bumped into modemmanager and NetworkManager-l2tp blocking eval on one of my machines:

```
trace: mkDerivation: `name` ("NetworkManager-l2tp-gnome-1.2.10") must be consistent with `pname-version` "NetworkManager-l2tp-1.2.10"
```
