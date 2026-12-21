From: "RoGreat" <RoGreat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faugus-launcher: 2.6.5 -> 2.6.6
Date: Mon, 21 Dec 2026 21:33:51 +0000
Message-ID: <605695.c7927315005@nixpkgs.nixlore.dev>
In-Reply-To: <605695@nixpkgs.nixlore.dev>
References: <605695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605695#issuecomment-7927315005
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221213351.yTxBz2JunK5oVsUT4Oj8oXFfcUVjIlnJURvJgWmS08s@z>

I realized the video preview with the "What's new" changes doesn't actually show up. I wonder if it's some other GTK dependency I'm not familiar with. Will still approve merge just something minor.

https://github.com/user-attachments/assets/e15dc2b2-ffff-4753-a953-c121796549e3

It's actually in the logs:
```
Faugus 2.6.6
WebKit wasn't able to find a WebVTT encoder. Subtitles handling will be degraded unless gst-plugins-bad is installed.
```
