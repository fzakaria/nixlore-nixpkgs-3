From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document release process for NixOS
Date: Thu, 09 Oct 2014 17:31:03 +0000
Message-ID: <4442.c58546245@nixpkgs.nixlore.dev>
In-Reply-To: <4442@nixpkgs.nixlore.dev>
References: <4442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4442#issuecomment-58546245
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, exactly. Instead of postponing all destabilizing updates for a week or two, it is much better to just branch release-14.10 earlier. Another alternative that we newly have would be to put destabilizing changes into staging instead, which is anyway IMHO the correct place for them (especially if they cause lots of rebuilds).
