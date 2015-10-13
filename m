From: "wedens" <wedens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't enable copy-com service
Date: Tue, 13 Oct 2015 18:05:42 +0000
Message-ID: <10379.c147797972@nixpkgs.nixlore.dev>
In-Reply-To: <10379@nixpkgs.nixlore.dev>
References: <10379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10379#issuecomment-147797972
X-GitHub-Login: wedens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've found the error on startup:

```
Oct 14 00:03:59 nixos CopyConsole[599]: 0x00000000b58b9940 YAgentSyncInstance:Failed to do login by auth token tasks Exception - Description: Curl failed to post data (Couldn't resolve 
Oct 14 00:03:59 nixos CopyConsole[599]: 0x00000000b58b9940 CopyConsole::YCopyConsole:Exception - Description: Curl failed to post data (Couldn't resolve host name) Original: 155 Mapped:
Oct 14 00:03:59 nixos CopyConsole[599]: Error: Curl failed to post data
```
