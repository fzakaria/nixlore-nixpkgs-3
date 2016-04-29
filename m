From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: notify-osd no longer builds
Date: Fri, 29 Apr 2016 08:23:00 +0000
Message-ID: <15074.c215656730@nixpkgs.nixlore.dev>
In-Reply-To: <15074@nixpkgs.nixlore.dev>
References: <15074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15074#issuecomment-215656730
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think `exec_prefix` should have anything to do with executables, and both of them are closest in `$out`. IIRC it's for systems where during installation you put files into some directory (prefix) but when actually using the files, they're located in a different one (exec_prefix).
