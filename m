From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [WIP] filezilla: 3.31.0 -> 3.40.0, libfilezilla: 0.13.0 -> 0.15.1
Date: Tue, 05 Mar 2019 14:22:46 +0000
Message-ID: <56883.c469697653@nixpkgs.nixlore.dev>
In-Reply-To: <56883@nixpkgs.nixlore.dev>
References: <56883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56883#issuecomment-469697653
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tokudan this is not working for me, I'm getting assertion failures, e.g.:

> ./src/gtk/bitmap.cpp(982): assert "IsOk()" failed in GetSubBitmap(): invalid bitmap

If I untick "Show this dialog" and click "Continue", the main window seems OK, but try clicking the Session Manager: it would segfault.
