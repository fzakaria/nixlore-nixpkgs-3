From: "wedens" <wedens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't enable copy-com service
Date: Thu, 15 Oct 2015 14:13:46 +0000
Message-ID: <10379.c148398352@nixpkgs.nixlore.dev>
In-Reply-To: <10379@nixpkgs.nixlore.dev>
References: <10379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10379#issuecomment-148398352
X-GitHub-Login: wedens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hm, even started manually `CopyConsole` does almost nothing. It creates folders, but files are not synchronized. no errors. just stuck at `Syncing 49 kB`.  same for `CopyAgent`

copy works on Arch on my laptop (with different auto-start issue).
I guess I should find something with more stable client....
