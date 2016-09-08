From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lldb and gdb need to be signed on darwin
Date: Thu, 08 Sep 2016 16:21:33 +0000
Message-ID: <18420.c245653435@nixpkgs.nixlore.dev>
In-Reply-To: <18420@nixpkgs.nixlore.dev>
References: <18420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18420#issuecomment-245653435
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a little lost: yes, gdb/lldb need an entitlement/signature to actually debug things (we'll need to think through how to actually do that in a nice way), but how does the missing header (a compile-time thing as opposed to the runtime entitlements) fit in with the rest of this bug?
