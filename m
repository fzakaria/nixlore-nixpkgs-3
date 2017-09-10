From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] linux_custom: Allow custom modDirVersion
Date: Sun, 10 Sep 2017 17:21:21 +0000
Message-ID: <29216.c328357564@nixpkgs.nixlore.dev>
In-Reply-To: <29216@nixpkgs.nixlore.dev>
References: <29216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29216#issuecomment-328357564
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe the inner kernel build function should just expand `x.y` to `x.y.0`? Another thing less to worry in the common case...
