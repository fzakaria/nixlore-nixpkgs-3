From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackaudio: 1.9.10 -> 1.9.11-RC1
Date: Mon, 19 Jun 2017 12:27:55 +0000
Message-ID: <26626.c309424879@nixpkgs.nixlore.dev>
In-Reply-To: <26626@nixpkgs.nixlore.dev>
References: <26626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26626#issuecomment-309424879
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@magnetophon Ah, if KXStudio has been using it for months, then I think it's fine. Can you delete the jack-gcc5.patch file too please? Do you think we need to keep jack2Unstable at all? I see it's only used in libsoundio, so I guess that can use 1.9.11-RC1 instead?
