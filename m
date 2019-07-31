From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Thunderbird segfaults on NixOS
Date: Wed, 31 Jul 2019 16:13:18 +0000
Message-ID: <65563.c516917763@nixpkgs.nixlore.dev>
In-Reply-To: <65563@nixpkgs.nixlore.dev>
References: <65563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65563#issuecomment-516917763
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alapshin Thanks for looking into it. If we can't yet use 68, then we should issue a hotfix via a wrapper ASAP. This should also have a backport IMO.
