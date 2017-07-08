From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] KDE PIM Applications
Date: Sat, 08 Jul 2017 15:35:45 +0000
Message-ID: <27224.c313863314@nixpkgs.nixlore.dev>
In-Reply-To: <27224@nixpkgs.nixlore.dev>
References: <27224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27224#issuecomment-313863314
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

kmail has no icons. Installing oxygen with nix-env does not solve that issue.

I can run `kmail` for a second time and then it does not crash. I can then choose a maildir. This causes 1000's of messages to the console:
```
org.kde.pim.akonadicore: Resource id's don't match: "akonadi_maildir_resource_1" "akonadi.maildir_resource_0"
```
This is in a clean home directory.

The 'invalid parent' error also happens when running in a plasma5 environment.

In a plasma5 environment, the icons are present and I can configure a maildir and read mails there. This is more functionality than any previous attempt! In fact, it's better than kmail 1 because search works.
