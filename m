From: "Valodim" <Valodim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter: init 1.12.13+hotfix.8
Date: Thu, 27 Feb 2020 13:34:27 +0000
Message-ID: <76420.c591973113@nixpkgs.nixlore.dev>
In-Reply-To: <76420@nixpkgs.nixlore.dev>
References: <76420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76420#issuecomment-591973113
X-GitHub-Login: Valodim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for working on this!

I'm able to get flutter to run, including correctly working `flutter run` for a simple project as well as `flutter pub` calls. However, I can't get flutter to play nice with android-studio. I set the path to dart sdk and flutter as described above, but `Tools -> Flutter -> Flutter Doctor` gives me this output:

```
/nix/store/64jac0yg690i5w5nsk7fnjsgjqvipq04-flutter-stable-1.12.13+hotfix.5-unwrapped/bin/flutter doctor --verbose
Process finished with exit code 139
```

Running `flutter doctor` with this exact binary from the command line works just fine, and looks like it's also using android-studio's JRE.
