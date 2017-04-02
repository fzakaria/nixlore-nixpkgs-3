From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Roccat Ryos Keyboard not Working During Early Boot
Date: Sun, 02 Apr 2017 09:52:07 +0000
Message-ID: <24557.c290976075@nixpkgs.nixlore.dev>
In-Reply-To: <24557@nixpkgs.nixlore.dev>
References: <24557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24557#issuecomment-290976075
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been wondering whether it's possible to have some generic code for detecting what modules+firmwares would be (possibly) loaded by the kernel if all were visible.  The drivers surely should contain PCI ID lists or some other way to determine whether they should load...
