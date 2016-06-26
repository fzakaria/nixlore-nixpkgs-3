From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] albert: 0.8.8 -> 0.8.10
Date: Sun, 26 Jun 2016 11:22:08 +0000
Message-ID: <16492.c228596427@nixpkgs.nixlore.dev>
In-Reply-To: <16492@nixpkgs.nixlore.dev>
References: <16492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16492#issuecomment-228596427
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ericsagnes Yes, it is working fine. See:

``` shell
$ nixos-version 
16.09pre85639.453086a (Flounder)

$ albert --version
albert v0.8.10

$ albert
Warning: QFSFileEngine::open: No file name specified
Warning: Could not open  ""
QInotifyFileSystemWatcherEngine::addPaths: inotify_add_watch failed: No such file or directory
```

![screenshot_2016-06-26_08-18-48](https://cloud.githubusercontent.com/assets/1217934/16361963/fd0bcf1a-3b76-11e6-8403-49eeed3113ce.png)
