From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromedriver can't find Chromium
Date: Thu, 15 Feb 2018 23:31:59 +0000
Message-ID: <12505.c366097688@nixpkgs.nixlore.dev>
In-Reply-To: <12505@nixpkgs.nixlore.dev>
References: <12505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12505#issuecomment-366097688
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://sites.google.com/a/chromium.org/chromedriver/capabilities#TOC-Using-a-Chrome-executable-in-a-non-standard-location mentions
```java
ChromeOptions options = new ChromeOptions();
options.setBinary("/path/to/other/chrome/binary");
```

Maybe this points to a different default we can patch than the OPs?
