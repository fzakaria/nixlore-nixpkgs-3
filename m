From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Search path fixes, v2
Date: Mon, 18 Apr 2016 10:54:47 +0000
Message-ID: <14694.c211326620@nixpkgs.nixlore.dev>
In-Reply-To: <14694@nixpkgs.nixlore.dev>
References: <14694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14694#issuecomment-211326620
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I think that we indeed can merge it as is -- `get{Dev,Lib,Bin}` are quite regex-able functions, so when (if) we implement the plan we can just go over the code, replace them where found and drop `get???` from the library.

Rebased and updated as per @vcunat's comments (and replaced all the new `makeLibraryPathOutputs` usages).
