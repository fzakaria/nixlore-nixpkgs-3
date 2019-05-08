From: "hargobind" <hargobind@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox 1548973 Hotfix (addons disabled due to expired intermediate certificate)
Date: Wed, 08 May 2019 08:01:39 +0000
Message-ID: <60916.c490389557@nixpkgs.nixlore.dev>
In-Reply-To: <60916@nixpkgs.nixlore.dev>
References: <60916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60916#issuecomment-490389557
X-GitHub-Login: hargobind
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In pre-Quantum FF (versions 56, 55, etc.), I tried following some of the instructions in this thread, but didn't have success with extensions working again. 

Finally I found [this thread](https://www.reddit.com/r/firefox/comments/bkspmk/addons_fix_for_5602_older/) on Reddit which basically goes through the same process mentioned by @camy011 about extracting and installing the certificate, but it also includes the last **important** step about running a command needed to re-verify the signatures of all add-ons.
