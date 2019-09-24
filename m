From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zoom-us SSO open empty browser page
Date: Tue, 24 Sep 2019 18:09:12 +0000
Message-ID: <69352.c534680251@nixpkgs.nixlore.dev>
In-Reply-To: <69352@nixpkgs.nixlore.dev>
References: <69352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69352#issuecomment-534680251
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

set in your `~/.config/zoomus.conf`:
```
embeddedBrowserForFacebookLogin=true
embeddedBrowserForGoogleLogin=true
embeddedBrowserForSSOLogin=true
```
I'm not sure why it doesn't work by default.
