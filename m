From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reredirect: init at 0.2
Date: Tue, 03 Sep 2019 16:38:26 +0000
Message-ID: <62868.c527539167@nixpkgs.nixlore.dev>
In-Reply-To: <62868@nixpkgs.nixlore.dev>
References: <62868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62868#issuecomment-527539167
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tobim I'm having a trouble with the `relink` binary provided:
```
nixpkgs on  HEAD [?] 
❯ /nix/store/0qppcyzvfbr7sryrrhq6v8albgy5f6ry-reredirect-0.2/bin/relink 31660
/nix/store/0qppcyzvfbr7sryrrhq6v8albgy5f6ry-reredirect-0.2/bin/relink: line 46: reredirect: command not found
```
