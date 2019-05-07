From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] standardnotes: 3.0.6 -> 3.0.15
Date: Tue, 07 May 2019 12:37:49 +0000
Message-ID: <60796.c490061515@nixpkgs.nixlore.dev>
In-Reply-To: <60796@nixpkgs.nixlore.dev>
References: <60796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60796#issuecomment-490061515
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ubuntu build via nix-review fails with:
```
Unable to read JSON file /home/dev/.config/Standard Notes/Updates/settings.json
Checking for updates...
./results/standardnotes/bin/standardnotes: line 2: 16497 Trace/breakpoint trap   (core dumped) /nix/store/52q5i9bahsf5m92cji20f5kv5kqd2xz4-appimage-run/bin/appimage-run /nix/store/p36qyc7rzi9nf8jm27xad1ypn1caz4jb-standardnotes-3.0.8/share/standardNotes.AppImage

```
