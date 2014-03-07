From: "berdario" <berdario@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Added jitsi
Date: Fri, 07 Mar 2014 15:45:22 +0000
Message-ID: <1889.c37035818@nixpkgs.nixlore.dev>
In-Reply-To: <1889@nixpkgs.nixlore.dev>
References: <1889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1889#issuecomment-37035818
X-GitHub-Login: berdario
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned on irc, right now you'll get tons of exceptions like:

```
Failed to register custom Renderer org.jitsi.impl.neomedia.jmfext.media.renderer.video.JAWTRenderer with JMF

Failed to initialize the java.awt.SystemTray implementation.
```

but the main functionality of the program is there
