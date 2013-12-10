From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mesa no longer builds libOSMesa.so
Date: Tue, 10 Dec 2013 15:38:20 +0000
Message-ID: <1228.c30237599@nixpkgs.nixlore.dev>
In-Reply-To: <1228@nixpkgs.nixlore.dev>
References: <1228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1228#issuecomment-30237599
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, pushed the change for both wine versions into x-updates. Configure finds it, and it remains in runtime closure, so hopefully it works. Otherwise reopen.
