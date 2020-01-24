From: "rizary" <rizary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos android sdk license
Date: Fri, 24 Jan 2020 14:10:14 +0000
Message-ID: <23910.c578145064@nixpkgs.nixlore.dev>
In-Reply-To: <23910@nixpkgs.nixlore.dev>
References: <23910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23910#issuecomment-578145064
X-GitHub-Login: rizary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using `nixos-20.03pre-git` and my `$HOME/.config/nixpkgs/config.nix` already contained:

```
{ android_sdk.accept_license = true;
}
```

But when I run `nix-shell` inside my android project, I still get an error:

```
You must accept the Android Software Development Kit License Agreement at
https://developer.android.com/studio/terms
by setting nixpkgs config option 'android_sdk.accept_license = true;'
```

I try to use @uniphil hack, but still I got the android sdk license issue.
