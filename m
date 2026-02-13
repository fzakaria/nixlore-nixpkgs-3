From: "Thesola10" <Thesola10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: live kernel patching using kexec
Date: Fri, 13 Feb 2026 18:50:58 +0000
Message-ID: <10726.c3898807125@nixpkgs.nixlore.dev>
In-Reply-To: <10726@nixpkgs.nixlore.dev>
References: <10726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10726#issuecomment-3898807125
X-GitHub-Login: Thesola10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New kernel feature inbound from 6.19: [Live Update Orchestrator](https://www.kernel.org/doc/html/latest/core-api/liveupdate.html)! From what I understand, one could zip NixOS userland, containers, etc. into LUO contexts which can be preserved across `kexec` for essentially the ideal kernel upgrade handover we've been waiting for!
