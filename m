From: "M-Gregoire" <M-Gregoire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] standardnotes: init at 2.3.12
Date: Fri, 09 Nov 2018 08:11:32 +0000
Message-ID: <49370.c437282574@nixpkgs.nixlore.dev>
In-Reply-To: <49370@nixpkgs.nixlore.dev>
References: <49370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49370#issuecomment-437282574
X-GitHub-Login: M-Gregoire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your answer. The [release page](https://github.com/standardnotes/desktop/releases/tag/v2.3.11) of standardnotes offers multiple files in the release.

By default, `fetchFromGithub` takes the source archive (`.tar.gz`) but I would like to specify another file instead (the `.AppImage` which is different between architecture). I first thought `fetchFromGithub` would use the sha256 in order do find the correct file but this is not the case (which seems quite normal after thinking about it...).

Anyway, is there a way to specify which file to download from the release with `fetchFromGithub` or do I have to use `fetchUrl` ?

Thank you for your help

EDIT: I will edit my package so It compiles standardnotes from source but I'm still interested of knowing whether It's actually possible to specify a file to `fetchFromGithub`.
