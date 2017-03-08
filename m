From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] security-wrapper: Don't remove the old paths yet as that can create migration pain
Date: Wed, 08 Mar 2017 15:37:31 +0000
Message-ID: <23641.c285074869@nixpkgs.nixlore.dev>
In-Reply-To: <23641@nixpkgs.nixlore.dev>
References: <23641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23641#issuecomment-285074869
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You've outrun me :) One potential problem is that new sudo and other setuids won't be used with old environment but that's okay I guess. Thanks!
