From: "abrouwers123" <abrouwers123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-firmware: ath11k wifi broken (affecting a lot of AMD Thinkpads)
Date: Fri, 01 Jan 2027 15:42:45 +0000
Message-ID: <608412.c8284620182@nixpkgs.nixlore.dev>
In-Reply-To: <608412@nixpkgs.nixlore.dev>
References: <608412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/608412#issuecomment-8284620182
X-GitHub-Login: abrouwers123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to put a strong +1 for reversion, I downloaded the nixos ISO from the homepage today, and was quite surprised to not have wifi. My machine lacks Ethernet, so I couldn't reliably install stable nixos (let alone open firefox to try and troubleshoot my issue).

I'm not sure which bugs the new firmware addresses, but it seems pretty bad to "wait for Qualcomm" without reverting for the time being. Would this have not been a showstopper for release?
