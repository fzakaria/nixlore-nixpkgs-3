From: "rizary" <rizary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter: init 1.12.13+hotfix.8
Date: Tue, 28 Jan 2020 01:13:31 +0000
Message-ID: <76420.c579033299@nixpkgs.nixlore.dev>
In-Reply-To: <76420@nixpkgs.nixlore.dev>
References: <76420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76420#issuecomment-579033299
X-GitHub-Login: rizary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@babariviere Hi! thank you for your answer, yet I still can't make it works. I really want to avoid using `<nixpkgs>` in my development environment. If you have time, would you mind to take a look my code here: https://github.com/Rizary/flutter-template/blob/master/shell.nix.

This is a very simple template for flutter that I created. every time I run `nix-shell` it still cause an error:
```
error: You must accept the Android Software Development Kit License Agreement at
https://developer.android.com/studio/terms
by setting nixpkgs config option 'android_sdk.accept_license = true;'

(use '--show-trace' to show detailed location information)
```
