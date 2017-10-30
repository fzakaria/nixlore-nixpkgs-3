From: "castilma" <castilma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clementineFree segfaults
Date: Mon, 30 Oct 2017 20:01:58 +0000
Message-ID: <30894.c340566754@nixpkgs.nixlore.dev>
In-Reply-To: <30894@nixpkgs.nixlore.dev>
References: <30894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30894#issuecomment-340566754
X-GitHub-Login: castilma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

did you install any packages like gstreamer{,-plugins}?
what is your DE? I have xfce installed.

i have no idea how gstreamer works under the hood. maybe we/I should try to understand the error message, where it comes from and how to get more information. is there a simpler way to get debuginfo than [this](https://nixos.org/nixpkgs/manual/#sec-modify-via-packageOverrides)?
