From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE "Help Center" not working
Date: Sun, 23 Sep 2018 05:00:47 +0000
Message-ID: <46539.c423792130@nixpkgs.nixlore.dev>
In-Reply-To: <46539@nixpkgs.nixlore.dev>
References: <46539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46539#issuecomment-423792130
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the relevant journalctl line:

```
Sep 23 04:44:01 nixos xsession[790]: org.kde.khelpcenter: could not start process ("--stylesheet", "/run/current-system/sw/share/khelpcenter/table-of-contents.xslt", "--output", "/home/demo/.cache/khelpcenter/help/__en__plasma-desktop__index.docbook", "/run/current-system/sw/share/doc/HTML/en//plasma-desktop/index.docbook")
```
