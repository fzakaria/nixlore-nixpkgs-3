From: "mickours" <mickours@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox extension that uses native messaging does not work
Date: Tue, 25 Sep 2018 15:25:59 +0000
Message-ID: <47340.c424389323@nixpkgs.nixlore.dev>
In-Reply-To: <47340@nixpkgs.nixlore.dev>
References: <47340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47340#issuecomment-424389323
X-GitHub-Login: mickours
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure but it seems that the path where the manifest is looked up is set [here](https://dxr.mozilla.org/mozilla-central/source/toolkit/xre/nsXREDirProvider.cpp#264-271). 

Does anyone that know the code of Firefox can confirm?
