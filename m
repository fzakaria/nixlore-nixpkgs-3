From: "1RedOne" <1RedOne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: youtube-dl missing ffprobe and/or avprobe
Date: Wed, 07 Jun 2017 15:08:56 +0000
Message-ID: <5236.c306824870@nixpkgs.nixlore.dev>
In-Reply-To: <5236@nixpkgs.nixlore.dev>
References: <5236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5236#issuecomment-306824870
X-GitHub-Login: 1RedOne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fix of moving FFProbe in the same directory next to YoutubeDL.exe doesn't seem to work anymore with the new release of YoutubeDl.exe.  Is there a new approach the user should follow to allow for download and extraction to MP3?  

How about a prompt when the user selects `--Extract-Audio` to allow the user to download a FFMpeg at that time?
