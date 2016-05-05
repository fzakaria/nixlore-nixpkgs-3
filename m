From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broken swraid boot/shutdown sequence
Date: Thu, 05 May 2016 13:24:57 +0000
Message-ID: <15226.c217153765@nixpkgs.nixlore.dev>
In-Reply-To: <15226@nixpkgs.nixlore.dev>
References: <15226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15226#issuecomment-217153765
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, there are plenty of ways to lose; the `cut -f` on `/proc/$pid/stat` will also stop working if the binary name contains spaces (since `comm` is the second field).
