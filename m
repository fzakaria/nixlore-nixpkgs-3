From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: iwlist interface scan sometimes reports print allocation error
Date: Tue, 03 Nov 2015 09:51:53 +0000
Message-ID: <10803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10803
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the Live CD, occasionally the `iwlist interface scan` command returns: `print_scanning_info: Allocation failed`.

Apparently this has to do with lots of access points. My scan returns 47 cells right now.

Googling this error a bit, showed that some patches have been made for this? But I'm not really understanding why it happens and if there has been a fix, and where that fix has been applied.

Is `iw interface scan` the same thing or different?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10803
