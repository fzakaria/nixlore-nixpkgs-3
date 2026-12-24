From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] rust-rover: 2026.3.2 -> 2026.3.3
Date: Thu, 24 Dec 2026 10:48:38 +0000
Message-ID: <606830.c8030281692@nixpkgs.nixlore.dev>
In-Reply-To: <606830@nixpkgs.nixlore.dev>
References: <606830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606830#issuecomment-8030281692
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @CharliePrm88,

Thanks! 

You can find general info about the backporting process in the section about acceptable backports thats linked in the PR description. 

Specifically for the IDEs I try to stick to a system where the current NixOS release stays on the same minor version (so 2026.3 in this case). We should only break this pattern if for some reason there's a security update that JetBrains doesn't backport or if we run into other practical issues backporting security releases to older release lines.

Happy holidays to you as well!
