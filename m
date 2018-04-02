From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: K3b doesn't find libcdparanoia nor flac encoder
Date: Mon, 02 Apr 2018 11:00:06 +0000
Message-ID: <38325.c377907247@nixpkgs.nixlore.dev>
In-Reply-To: <38325@nixpkgs.nixlore.dev>
References: <38325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38325#issuecomment-377907247
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I copied the command from the K3b link in the original post:
```
flac -V -o %f --force-raw-format --endian=little --channels=2 --sample-rate=44100 --sign=signed --bps=16 -T ARTIST=%a -T TITLE=%t -T TRACKNUMBER=%n -T DATE=%y -T ALBUM=%m -
```

I added this as an external audio encoder. Tried to use it but the ripping stopped and showed an error immediately:
```
Could not load libcdparanoia.
```
