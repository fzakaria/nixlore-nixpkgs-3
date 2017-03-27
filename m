From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Strange issue with multiple outputs on gfortran (and maybe others?) in Darwin
Date: Mon, 27 Mar 2017 15:05:02 +0000
Message-ID: <24197.c289482099@nixpkgs.nixlore.dev>
In-Reply-To: <24197@nixpkgs.nixlore.dev>
References: <24197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24197#issuecomment-289482099
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One bad thing is that on Darwin `libstdc++.dylib` and similar ones keep whole gcc alive (which is huge).  We've fixed that on other platforms.
