From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS cloud images should not include references to regulatory.db
Date: Thu, 19 Apr 2018 17:13:49 +0000
Message-ID: <39107.c382812703@nixpkgs.nixlore.dev>
In-Reply-To: <39107@nixpkgs.nixlore.dev>
References: <39107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39107#issuecomment-382812703
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAICT this is not a NixOS problem but rather kernel and/or ec2 problem since cfg80211 doesn't get loaded on e.g. QEMU (and that there's that non-NixOS thread you found).
