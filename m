From: "plabadens" <plabadens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: utsushi fails to scan with ES-60W
Date: Wed, 05 Aug 2020 15:37:40 +0000
Message-ID: <71070.c669265258@nixpkgs.nixlore.dev>
In-Reply-To: <71070@nixpkgs.nixlore.dev>
References: <71070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71070#issuecomment-669265258
X-GitHub-Login: plabadens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been having a very similar issue with `utsushi` and a DS-360W scanner. I've tried to run `utsushi-scan-cli`, but the result is the same as when running `scanimage` or `utsushi` directly: the scan seems to go through, but no output is created.

- `scanimage` produces the following error:  
  ```
  scanimage: rounded value of br-x from 214.093 to 214.093
  scanimage: received signal 13
  scanimage: trying to stop scanner
  scanimage: sane_read: Operation was canceled
  ```
- `utsushi-scan-cli` fails silently.
