From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa_noglu.drivers closure size increase
Date: Sat, 24 Sep 2016 10:18:58 +0000
Message-ID: <18840.c249357422@nixpkgs.nixlore.dev>
In-Reply-To: <18840@nixpkgs.nixlore.dev>
References: <18840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18840#issuecomment-249357422
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you know if there is any obstacle to splitting llvm into multiple outputs?

It seems the only viable way. I see no switch in LLVM to specify the output (like all autotool-based packages have), so it will be more complex. Let me have a look...
