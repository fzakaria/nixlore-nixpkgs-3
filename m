From: "ericdallo" <ericdallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter: init 1.12.13+hotfix.8
Date: Sun, 05 Apr 2020 20:26:19 +0000
Message-ID: <76420.c609477097@nixpkgs.nixlore.dev>
In-Reply-To: <76420@nixpkgs.nixlore.dev>
References: <76420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76420#issuecomment-609477097
X-GitHub-Login: ericdallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @babariviere, Im using this and it's working great.
To use flutter and the `lsp-dart` in emacs, I need to specify the path for the `dart-sdk`. I notified that in somewhere has the dart-sdk from flutter-sdk.
```
/nix/store/bxyz9r12vvlg2n37kmpk2rqjxi4s70gj-flutter-stable-1.12.13+hotfix.8-unwrapped/bin/cache/dart-sdk
```
But the flutter executable is in other folder than that: 
```
/nix/store/p3c9ixrpwrwnlslnlz5hz0rbjbjml1nh-flutter-stable-1.12.13+hotfix.8/bin/flutter
```

Do you know how can I access this `unwrapped` folder dynamically to get the dart-sdk?

If some way I could access via a symlink from the flutter bin dir, it will solve this
