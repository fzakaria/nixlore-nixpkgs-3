From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gst_plugins_good doesn't have libsoup support
Date: Tue, 13 Jan 2015 21:54:09 +0000
Message-ID: <5749.c69827912@nixpkgs.nixlore.dev>
In-Reply-To: <5749@nixpkgs.nixlore.dev>
References: <5749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5749#issuecomment-69827912
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just noticed that:

```
gst_plugins_good = callPackage ../development/libraries/gstreamer/legacy/gst-plugins-good {};
```

So we have two different expressions for the same package. I'm guessing libsoup isn't an input on the legacy one.
