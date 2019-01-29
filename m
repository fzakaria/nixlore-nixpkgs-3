From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emby: 3.5.3.0 -> 4.0.1.0
Date: Tue, 29 Jan 2019 17:01:42 +0000
Message-ID: <54833.c458620977@nixpkgs.nixlore.dev>
In-Reply-To: <54833@nixpkgs.nixlore.dev>
References: <54833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54833#issuecomment-458620977
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The 4.x is also not in https://github.com/MediaBrowser/Emby where I think the actual development was.
> 
> They actually keep their releases [here]([](https://github.com/MediaBrowser/Emby.Releases/releases/tag/4.0.1.0)).

Yeah, but that doesn't seem to contain any source or license.

I tried to download the `.tar.gz` just now which contained a more or less empty readme and some apk's.

```
Emby.Releases-4.0.1.0/
├── android
│   ├── MediaBrowser.Mobile-googlearmv7-release.apk
│   └── MediaBrowser.Mobile-googlex86-release.apk
└── README.md
```

So there's no license information what so ever since the 4.x is not in the repo that looks like the development repo or bundled with the actual binaries.
