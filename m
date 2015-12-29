From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: add -beta and -unstable variants
Date: Tue, 29 Dec 2015 09:59:09 +0000
Message-ID: <11997.c167758836@nixpkgs.nixlore.dev>
In-Reply-To: <11997@nixpkgs.nixlore.dev>
References: <11997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11997#issuecomment-167758836
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If every [difference between Google Chrome and Chromium](https://chromium.googlesource.com/chromium/src/+/master/docs/chromium_browser_vs_google_chrome.md) that depends on the distro is made the same, then I too see no reason to keep Google Chrome. The only remaining differences will be the logo and some reporting. I do use both Google Chrome (Widevine, Flash) and Chromium at the moment, because I prefer to have flash disabled for most sites. If I want to keep this distinction, I could just create an additional Chromium package with those extensions enabled and setting --user-data-dir to something different.
