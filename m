From: "Thesola10" <Thesola10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: live kernel patching using kexec
Date: Thu, 05 Mar 2026 13:34:01 +0000
Message-ID: <10726.c4005094239@nixpkgs.nixlore.dev>
In-Reply-To: <10726@nixpkgs.nixlore.dev>
References: <10726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10726#issuecomment-4005094239
X-GitHub-Login: Thesola10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still going to require some work on the systemd+CRIU side, but LUO could very much be used as a CRIU backend. Needless to say, this is out of scope for NixOS for now.
