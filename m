From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] anbox: init at 2019-03-07
Date: Tue, 19 Mar 2019 12:22:19 +0000
Message-ID: <57826.c474339514@nixpkgs.nixlore.dev>
In-Reply-To: <57826@nixpkgs.nixlore.dev>
References: <57826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57826#issuecomment-474339514
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If anbox works like Android the routing tables for the default route should be in other routing tables then `main`. Just use `adb shell ip rule` to list them and then `adb shell ip route show table <table>`.
